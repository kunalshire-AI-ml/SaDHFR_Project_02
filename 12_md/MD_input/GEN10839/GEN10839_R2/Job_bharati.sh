gmx grompp -f step4.0_minimization.mdp -c step3_input.gro -r step3_input.gro -p topol.top -n index.ndx -o em.tpr -maxwarn 1
gmx mdrun -deffnm em -v -nb gpu -bonded gpu -pme gpu -npme 1 -nstlist 200 -ntmpi 4 -ntomp 12
gmx grompp -f step4.1_equilibration.mdp -c em.gro -r step3_input.gro -p topol.top -n index.ndx -o eq.tpr
gmx mdrun -deffnm eq -v -nb gpu -bonded gpu -pme gpu -npme 1 -nstlist 200 -ntmpi 4 -ntomp 12
gmx grompp -f step5_production.mdp -c eq.gro -t eq.cpt -p topol.top -n index.ndx -o md_GEN10839_R2.tpr
gmx mdrun -deffnm md_GEN10839_R2 -v -nb gpu -bonded gpu -pme gpu -npme 1 -nstlist 200 -ntmpi 4 -ntomp 12

















