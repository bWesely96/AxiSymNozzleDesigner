# AxiSymNozzleDesigner
Extremely simple, isentropic method of characteristics simulation of a diverging nozzle. Future plans include optimizing the number of waves to minimize error and iterating to a target Mach number
 
 **DISCRIPTION**

 This program uses the method of characteristics to solve for ideal 
 conical gas nozzle geometries. The program outputs 2 figures depicting
 characteristic and mach field, as well as the exit mach,
 area ratio, and area ratio error.

 **INPUTS**

 - Max turning angle "thetai"
 Maximum turning angle, thetai ,directly affects the exit mach number and area ratio. 

 - Number of waves "n" 
 Number of finite waves to approximate prandtl meyer expansion. n can be increased for a more detailed wall geometry at expense of computational time. A good starting value is 100.

 - Starting points "xi,x2,ri"
 these are the initial non-dimensionalized points where calculations are started. The origin is the center of the throat, (xi,ri) is the throat diameter, and x2 (optional) is the length of the expansion section.

 - initial properties "Mi,g"
 Mi is the throat mach number which is 1 by definition and g is the
 ratio of specific heats

 - Exp_Profile
 This varible controls the contour of the concave expansion section where the waves emanate. This can be a vertex for a minimum length nozzle or a circular, parabolic, or cubic profile.
 
 **FUNCTIONS**

 - first_Row
 This function solves for the properties along the expansion given the
 change in flow angle defined by the wall contour.

 - Nutheta_axi
 This function iterates throught the expansion matrix using data from the previous points.

 - Nu_theta_solve
 This is the core function that solves the approximated compatibility
 equations for the properties at a new point.

 - WallPoints
 After the characteristic mesh has been defined, this function determines the wall points.
