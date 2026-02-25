 public with sharing class PasswordAttemptCheck {

    public static String correctPassword = 'Apatkar@123';
    public static Integer attemptCounter = 1;
    
    
    
    public static String handlePasswordAttempts(String passwordInput) {
        if(passwordInput != correctPassword){
            if(attemptCounter > 3){
                return 'Maximum limit reahced';
            }
            attemptCounter++;
            return 'Incorrect Password'; 
                }else{
                    return 'Correct Password';
                }
    }
}