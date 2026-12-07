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
// package org.allbinary.business.user
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "User"
import "UserInterface"
import "TransformInfoHttpInterface"
import "HttpServletRequest"
import "RequestParams"
import "HashMap"
import "UserRoleData"
import "CreateUserFactory"
import "TransformInfoInterface"

public class NewUserFactory : JObject
{
public:
   NewUserFactory jinit_NewUserFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void NewUserFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject NewUserFactory_getInstance()
{
        return (User { }).jinit_User_0();
}

JObject NewUserFactory_getInstance1(JObject transformInfoInterface)
{
      PageContext jtemp1;
      RequestParams jtemp2;
      HashMap jtemp3;
        JObject httpTransformInfoInterface;
        HttpServletRequest httpServletRequest;
        HashMap hashMap;
        JString role;
        httpTransformInfoInterface = ((JObject)(transformInfoInterface));
        jtemp1 = ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface));
        httpServletRequest = ((HttpServletRequest)(jtemp1.getRequest()));
        jtemp2 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(httpServletRequest);
        hashMap = jtemp2.toHashMap();
        jtemp3 = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
        role = ((JString)(jtemp3.get_((UserRoleData_jclinit(), UserRoleData_NAME).toString())));
        hashMap.put((UserRoleData_jclinit(), UserRoleData_NAME).toString(), role);
        return CreateUserFactory_getInstance1(hashMap);
}

JObject NewUserFactory_getInstance2(HttpServletRequest httpServletRequest, HashMap propertiesHashMap)
{
      RequestParams jtemp4;
        if (propertiesHashMap != null) {
            HashMap requestHashMap;
            JString roleString;
            jtemp4 = (RequestParams { }).jinit_RequestParams_1_HttpServletRequest(httpServletRequest);
            requestHashMap = jtemp4.toHashMap();
            roleString = ((JString)(propertiesHashMap.get_((UserRoleData_jclinit(), UserRoleData_NAME).toString())));
            requestHashMap.put((UserRoleData_jclinit(), UserRoleData_NAME).toString(), roleString);
            return CreateUserFactory_getInstance1(requestHashMap);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Null HashMap")));
        }
}


