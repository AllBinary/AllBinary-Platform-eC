/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonLabels"
import "HttpRequestUtil"
import "AbPath"
import "URLGLOBALS"
import "StringUtil"
import "HttpFilePermissions"
import "BasicArrayList"
import "UserRole"
import "BasicUserRole"
import "AuthenticationHelper"

public class AuthenticationHelperUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_AuthenticationHelperUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }

   AuthenticationHelperUtil jinit_AuthenticationHelperUtil_0()
   {
      jinit_JObject_0();
      jfields_AuthenticationHelperUtil();
      return this;
   }
   virtual bool isAuthorized(AuthenticationHelper authenticationHelper, JString filePath)
   {
      LogConfigTypeFactory jtemp1;
      CommonLabels jtemp2;
      HttpRequestUtil jtemp3;
      StringUtil jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        int endIndex;
        AbPath fullPath;
        HttpFilePermissions downloadFilePermissions;
        BasicArrayList userRoles;
        UserRole userRole;
        BasicUserRole basicUserRole;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEWERROR)) {
            jtemp2 = CommonLabels_getInstance();
            this.logUtil.putF(JR_concat(JR_ofString(jtemp2.START), JR_ofString(filePath)), this, JR_lit("isAuthorized()"));
        }
        jtemp3 = HttpRequestUtil_getInstance();
        endIndex = jtemp3.getLastSeparatorIndex(filePath);
        jtemp4 = StringUtil_getInstance();
        fullPath = (AbPath { }).jinit_AbPath_2(JR_concat(JR_ofString(URLGLOBALS_getWebappPath()), JR_ofString(filePath.substring_2(0, endIndex))), jtemp4.EMPTY_STRING);
        downloadFilePermissions = (HttpFilePermissions { }).jinit_HttpFilePermissions_1(fullPath);
        userRoles = downloadFilePermissions.getUserRoles();
        userRole = authenticationHelper.getRole();
        basicUserRole = userRole.getBasicUserRole();
        if (userRoles.contains(basicUserRole)) {
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
                this.logUtil.putF(JR_lit("Authorized"), this, JR_lit("isAuthorized()"));
            }
            return true;
        } else {
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Not Authorized: ")), JR_ofString(basicUserRole.toString())), this, JR_lit("isAuthorized()"));
            }
            return false;
        }
   }
};

AuthenticationHelperUtil AuthenticationHelperUtil_instance;

void AuthenticationHelperUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AuthenticationHelperUtil_instance = (AuthenticationHelperUtil { }).jinit_AuthenticationHelperUtil_0();
}

AuthenticationHelperUtil AuthenticationHelperUtil_getInstance()
{
        return (AuthenticationHelperUtil_jclinit(), AuthenticationHelperUtil_instance);
}


