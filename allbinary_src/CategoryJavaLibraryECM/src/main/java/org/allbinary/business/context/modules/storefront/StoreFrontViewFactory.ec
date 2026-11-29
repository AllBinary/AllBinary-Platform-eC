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
// package org.allbinary.business.context.modules.storefront
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StoreFrontsEntityFactory"
import "StoreFrontsEntity"
import "StoreFrontView"
import "DomNodeInterface"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class StoreFrontViewFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_StoreFrontViewFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreFrontViewFactory jinit_StoreFrontViewFactory_0()
   {
      jinit_JObject_0();
      jfields_StoreFrontViewFactory();
      {
      }
      return this;
   }
};


void StoreFrontViewFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject StoreFrontViewFactory_getInstance1(JString storeName)
{
      StoreFrontsEntityFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StoreFrontsEntity storeFronts;
            jtemp1 = StoreFrontsEntityFactory_getInstance();
            storeFronts = jtemp1.getStoreFrontsEntityInstance();
            { JObject jreturnValue = ((JObject)((StoreFrontView { }).jinit_StoreFrontView_1(storeFronts.getStoreFrontInterface(storeName)))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.FACTORYERROR)) {
                logUtil.put(commonStrings.EXCEPTION, JR_lit("StoreFrontFactory"), commonStrings.GET_INSTANCE, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


