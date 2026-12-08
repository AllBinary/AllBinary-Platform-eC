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
// package org.allbinary.logic.communication.smtp.configuration.user.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UserInterface"
import "AbeFactory"
import "UserEmailEventListenerInterface"
import "AbeClientInformationInterface"
import "UserEmailEventConfigurationInterface"

public class UserEmailEventListenerFactory : JObject
{
public:
   UserEmailEventListenerFactory jinit_UserEmailEventListenerFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void UserEmailEventListenerFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject UserEmailEventListenerFactory_getInstance3(JObject abeClientInformation, JObject userEmailEventConfigurationInterface, JObject userInterface)
{
      AbeFactory jtemp1;
        JObject * params;
        JClass * classes;
        params = ((JObject *) JR_newArray(sizeof(JObject), 1));
        classes = ((JClass *) JR_newArray(sizeof(JClass), 1));
        classes[0] = JR_classOf(class(JObject));
        params[0] = ((JObject)(userInterface));
        jtemp1 = AbeFactory_getInstance();
        return ((JObject)(jtemp1.getInstance4(abeClientInformation, ((JString)((void * (*)(void *))JR_method(userEmailEventConfigurationInterface, "getEventListenerClassPath"))(userEmailEventConfigurationInterface)), (void *)(classes), (void *)(params))));
}


