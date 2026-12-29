//! Fonctions courtes, exportées séparément pour le compilateur MC68000.
//! Les opérations de somme et de différence sont modulo 2^32.
//!
//! ```
//! use ir68_3d::fixed::{ir68_q15, ir68_dot2};
//! assert_eq!(ir68_q15(1, -1), -1);
//! assert_eq!(ir68_dot2(2, 4, 3, -2), 2);
//! ```

/// Produit exact de deux mots signés.
#[no_mangle]
#[inline(never)]
pub extern "C" fn ir68_wide(x: i16, y: i16) -> i32 {
    x as i32 * y as i32
}

/// Produit en virgule fixe avec troncature arithmétique. Le retour sur
/// 16 bits reboucle, notamment pour le carré de -32768 en Q15.
#[inline(always)]
pub fn mul_shift<const SHIFT: u32>(x: i16, y: i16) -> i16 {
    assert!(SHIFT < 32);
    ((x as i32 * y as i32) >> SHIFT) as i16
}

macro_rules! fixed {
    ($name:ident, $bits:expr) => {
        #[doc = concat!("Produit signé, décalage de ", stringify!($bits), " bits.")]
        #[no_mangle]
        pub extern "C" fn $name(x: i16, y: i16) -> i16 {
            mul_shift::<$bits>(x, y)
        }
    };
}
fixed!(ir68_q8, 8);
fixed!(ir68_q15, 15);
fixed!(ir68_q16, 16);
fixed!(ir68_q17, 17);
fixed!(ir68_q19, 19);

/// Produit scalaire à deux composantes, arguments x, u, y, v.
#[no_mangle]
#[inline(never)]
pub extern "C" fn ir68_dot2(x: i16, u: i16, y: i16, v: i16) -> i32 {
    (x as i32 * u as i32).wrapping_add(y as i32 * v as i32)
}

/// Déterminant de deux points, arguments x, y, u, v.
#[no_mangle]
#[inline(never)]
pub extern "C" fn ir68_det2(x: i16, y: i16, u: i16, v: i16) -> i32 {
    (x as i32 * v as i32).wrapping_sub(y as i32 * u as i32)
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn signs() {
        assert_eq!(ir68_q15(-32768, -32768), -32768);
        assert_eq!(ir68_q17(-1, 1), -1);
        assert_eq!(ir68_wide(-32768, -32768), 1 << 30);
        assert_eq!(mul_shift::<31>(-1, 1), -1);
    }
    #[test]
    fn geometry() {
        assert_eq!(ir68_dot2(-32768, -32768, -32768, -32768), i32::MIN);
        assert_eq!(ir68_det2(2, 1, 3, 5), 7);
    }
}

