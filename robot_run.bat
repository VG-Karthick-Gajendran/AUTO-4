@REM #robot --timestamp -d Results -i User VLMS4.2.SP4_Regression

@REM #robot --timestamp -d Results -i Prerequisites VLMS4.2.SP4_Regression

@REM #robot --timestamp -d Results -i Regression VLMS4.2.SP4_Regression

@REM #robot --timestamp -d Results -i Sanity VLMS4.2.SP4_Regression

@REM # robot --timestamp -d Results -b VLMS4.2_Regression

@REM # robot -d Results -i Prerequisites -i Sanity -i Regression VLMS4.2_Regression

@REM # Usage:
@REM # -b is for debugging the specified file, -X is for exit the complete execution on test case failure, -d is for storing the reports in a designated dictionary,
@REM # -i is for include/run specified tags, -e is for exclude specified tags, --timestamp is for storing all report files.

@REM robot --timestamp -d Results_Admin_11Nov VLMS4.2.SP4_Regression

@REM robot --timestamp -d Results_Desig_Mgr_Reg_03_Nov -i Regression -e Sanity VLMS4.2.SP4_Regression\Desig_Manager_Regression.robot

@REM robot --timestamp -d Results_Admin_11Nov VLMS4.2.SP4_Regression

@REM robot --timestamp -d Results_Reg_11Nov -i Regression -e Sanity VLMS4.2.SP4_Regression

@REM robot --timestamp -d Results_testrun_12Nov -i testrun VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Asessment -i Assessment_Test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Admin -i Admin_Test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Content -i Content_test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Design -i Design_test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Execution -i Execution_test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/CCR -i CCR_test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Project -i Project_test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Report -i Report_test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Risk -i Risk_test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/System -i System_test VLMS4.2.SP4_Regression

@REM robot -d VLMS_4.2.4_HF-43_22Nov/Vault -i Vault_test VLMS4.2.SP4_Regression


@REM @echo off

@REM robot -d VLMS_4.2.4_HF-44_01Dec/Admin -i Admin_Test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_05Dec/Assessment -i Assessment_Test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_05Dec/CCR -i CCR_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_05Dec/Content -i Content_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_05Dec/Design -i Design_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_05Dec/Execution -i Execution_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_05Dec/Project -i Project_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_05Dec/Risk -i Risk_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_05Dec/System -i System_test VLMS4.2.SP4_Regression


@REM Second Run

@REM robot -d VLMS_4.2.4_HF-44_07Dec/Assessment -i Assessment_Test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_07Dec/CCR -i CCR_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_07Dec/Content -i Content_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_07Dec/Design -i Design_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_07Dec/Execution -i Execution_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_07Dec/Project -i Project_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_07Dec/Risk -i Risk_test VLMS4.2.SP4_Regression
@REM timeout /t 1800 /nobreak

@REM robot -d VLMS_4.2.4_HF-44_07Dec/System -i System_test VLMS4.2.SP4_Regression
@REM timeout /t 3600 /nobreak

@REM Third Run

robot -d VLMS_4.2.4_HF-46_09Jan/Admin -i Admin_Test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/Assessment -i Assessment_Test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/CCR -i CCR_test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/Content -i Content_test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/Design -i Design_test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/Execution -i Execution_test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/Project -i Project_test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/Report -i Report_test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/Risk -i Risk_test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/System -i System_test VLMS4.2.SP4_Regression
timeout /t 1800 /nobreak

robot -d VLMS_4.2.4_HF-46_09Jan/Vault -i Vault_test VLMS4.2.SP4_Regression



