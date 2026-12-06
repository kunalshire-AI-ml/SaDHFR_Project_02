gmx grompp -f step4.0_minimization.mdp -c step3_input.gro -r step3_input.gro -p topol.top -n index.ndx -o em.tpr -maxwarn 1
gmx mdrun -deffnm em -v -ntmpi 1 -ntomp 12 -pin on -nb gpu -pme gpu -bonded gpu -update gpu
gmx grompp -f step4.1_equilibration.mdp -c em.gro -r step3_input.gro -p topol.top -n index.ndx -o eq.tpr
gmx mdrun -deffnm eq -v -ntmpi 1 -ntomp 12 -pin on -nb gpu -pme gpu -bonded gpu -update gpu
gmx grompp -f step5_production.mdp -c eq.gro -t eq.cpt -p topol.top -n index.ndx -o md_GEN21197_R1.tpr
gmx mdrun -deffnm md_GEN21197_R1 -v -ntmpi 1 -ntomp 12 -pin on -nb gpu -pme gpu -bonded gpu -update gpu

















