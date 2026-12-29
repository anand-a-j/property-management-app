# Manager 

aneesh01@g.com
365365

# Residient

amal01@g.com
365365

# Bug fixes 
- in residient section fetching payment, maintainence , add visitors bugs need to fix
- add vistitor button need to hide if theire is no active lease
- resident change password with wrong page
- reject dialog ui fix 




# Changes required 
1. Update tenant onboarding occupancy fields: Replace Phone Number with Relationship. Keep only Full Name (required) and Relationship (dropdown). Use static options: Spouse, Child, Parent, Sibling, Friend, Relative, Other. Phone Number is not required.



2. after manager approval, user can add move in schdule details after sumbitting it current now wait for security approval; hence manager can also approve it.
but as by client said entire move in will be completed only after manager approve it so that also need to consider and update it;


3. There is an mis-match in move-out flow,
lib\module\admin\unit\view\unit_details\tab\unit_overview_tab.dart 
here in this screen will show move out form , but when comes to stepper it will finish in one button , so that mis-match flow need to fix 

before approaving move-out by the manager ther will be move out inpection  then only lease termination should be happen,

in move out inpection
Simplify the Move-Out Inspection form for the MVP:

Damage & Maintenance: Keep only Damage Found (Yes/No) and Damage Description (optional text). Remove Estimated Repair Cost and Repair Required. Any applicable security deposit deduction should be handled separately during security deposit return processing by the manager.

Key & Access Handover: Replace individual key/access card fields with one boolean field: all_keys_and_access_items_returned (Yes/No).

so payment side ,security deposit returning flow will be there 









