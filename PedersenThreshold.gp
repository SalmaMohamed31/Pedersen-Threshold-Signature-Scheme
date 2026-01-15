/*1. Choose Group*/
/*Reuse p and g from ElGamal*/
h = lift(Mod(g,p)^random(p-2))

/*2. Dealer Polynomial*/
a0 = random(p-2)   \\ secret
a1 = random(p-2)
f1 = Mod(a0 + a1*1, p-1)
f2 = Mod(a0 + a1*2, p-1)
f3 = Mod(a0 + a1*3, p-1)

/*3. Shares*/
s1 = lift(f1)
s2 = lift(f2)
s3 = lift(f3)


/*4. Commitments*/
C0 = lift(Mod(g,p)^a0)
C1 = lift(Mod(g,p)^a1)

/*5. Partial Signatures*/
H = lift(Mod(m,p-1))
p1 = lift(Mod(s3*H, p-1))
p2 = lift(Mod(s2*H, p-1))

/*6. Lagrange Coefficients (for players 1 & 2)*/
l1 = lift( Mod(2, p-1) * Mod(2-3, p-1)^(-1) )
l2 = lift( Mod(3, p-1) * Mod(3-2, p-1)^(-1) )

/*7. Final Signature*/
S = lift(Mod(p1*l1 + p2*l2, p-1))

/*8. Verify*/
left  = lift(Mod(g,p)^S)
right = lift(Mod(C0,p)^H)

print("Verify Mod(g,p)^S==Mod(C0,p)^H")
left == right