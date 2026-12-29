//! Adaptation minimale pour compiler la logique du POC en Rust autonome.
//! Seul le profil utilisé par le jeu (manette standard) est exposé.
pub mod input {
    pub struct Profile;
    impl Profile {
        pub const fn preset(n: u8) -> Self {
            assert!(n == 0);
            Self
        }
        #[inline(always)]
        pub fn remap(&self, mut keys: i32) -> i32 {
            if keys & 3 == 3 { keys &= !3; }
            if keys & 12 == 12 { keys &= !12; }
            keys & 511
        }
    }
}
pub mod affine {
    pub const fn slopes<const N: usize>(first:i16,step:i16)->Option<[i16;N]> {
        let mut table = [0;N];
        let mut n = 0;
        while n < N {
            let k = first as i64 + n as i64 * step as i64;
            if k < -32768 || k > 32767 {return None}
            table[n] = k as i16;
            n += 1;
        }
        Some(table)
    }
}
pub mod determinant {
    pub const fn shifts24()->[u8;256] {
        let mut tab=[0;256];
        let mut n=1;
        while n<256 {
            tab[n]=tab[n>>1]+1;
            n+=1;
        }
        tab
    }
}
pub mod coverage {
    #[inline(always)]
    pub fn cell_16(x:i32,y:i32)->Option<usize> {
        let col=(x>>10)+8;
        let row=(y>>10)+8;
        if (0..16).contains(&col) && (0..16).contains(&row) {
            Some((row*16+col) as usize)
        } else {None}
    }
    #[repr(transparent)]
    pub struct DepthColumns<const N:usize>([u8;N]);
    impl<const N:usize> DepthColumns<N> {
        #[inline(always)]
        pub fn include(&mut self,left:i32,right:i32) {
            for i in left.max(0)..right.min(N as i32) {
                // Clip explicite et même disposition que le masque matériel.
                unsafe {self.0.as_mut_ptr().add(i as usize).write_volatile(1)}
            }
        }
    }
}
