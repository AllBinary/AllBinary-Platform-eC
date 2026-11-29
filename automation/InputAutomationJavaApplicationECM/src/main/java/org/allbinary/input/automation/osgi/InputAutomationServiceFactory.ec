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
// package org.allbinary.input.automation.osgi
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ServiceFactory"
import "LogUtil"
import "CommonStrings"
import "InputAutomationJFrame"
import "Bundle"
import "ServiceRegistration"

public class InputAutomationServiceFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ServiceFactory") || JObject::jimplements(jname);
   }

   void jfields_InputAutomationServiceFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   InputAutomationServiceFactory jinit_InputAutomationServiceFactory_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationServiceFactory();
      {
      }
      return this;
   }
   virtual JObject getService(JObject bundle, JObject registration)
   {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("getService"));
        return InputAutomationJFrame_getInstance();
   }
   virtual void ungetService(JObject bundle, JObject registration, JObject service)
   {
   }
};

InputAutomationServiceFactory InputAutomationServiceFactory_inputAutomationServiceFactory;

void InputAutomationServiceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputAutomationServiceFactory_inputAutomationServiceFactory = (InputAutomationServiceFactory { }).jinit_InputAutomationServiceFactory_0();
}

InputAutomationServiceFactory InputAutomationServiceFactory_getInstance()
{
        return (InputAutomationServiceFactory_jclinit(), InputAutomationServiceFactory_inputAutomationServiceFactory);
}


