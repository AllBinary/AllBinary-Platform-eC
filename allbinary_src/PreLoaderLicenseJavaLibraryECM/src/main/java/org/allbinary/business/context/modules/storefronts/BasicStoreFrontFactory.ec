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
// package org.allbinary.business.context.modules.storefronts
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "BasicStoreFrontsEntity"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "BasicStoreFrontInterface"

public class BasicStoreFrontFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_BasicStoreFrontFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicStoreFrontFactory jinit_BasicStoreFrontFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicStoreFrontFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance1(JString storeName)
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicStoreFrontsEntity storeFronts;
            storeFronts = (BasicStoreFrontsEntity { }).jinit_BasicStoreFrontsEntity_0();
            { JObject jreturnValue = storeFronts.getStoreFrontInterface(storeName); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.FACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

BasicStoreFrontFactory BasicStoreFrontFactory_instance;

void BasicStoreFrontFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicStoreFrontFactory_instance = (BasicStoreFrontFactory { }).jinit_BasicStoreFrontFactory_0();
}

BasicStoreFrontFactory BasicStoreFrontFactory_getInstance()
{
        return (BasicStoreFrontFactory_jclinit(), BasicStoreFrontFactory_instance);
}


