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
// package org.allbinary.data.tables.advertisement.areas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "AdvertisementAreasEntity"
import "AdvertisementAreasEntityInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"

public class AdvertisementAreasEntityFactory : JObject
{
public:
   AdvertisementAreasEntityFactory jinit_AdvertisementAreasEntityFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString AdvertisementAreasEntityFactory_CLASSNAME;

void AdvertisementAreasEntityFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AdvertisementAreasEntityFactory_CLASSNAME = JR_lit("org.allbinary.data.tables.AdvertisementEntity");
}

JObject AdvertisementAreasEntityFactory_getInstance()
{
      LogConfigTypeFactory jtemp1;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { JObject jreturnValue = ((JObject)((AdvertisementAreasEntity { }).jinit_AdvertisementAreasEntity_0())); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.ENTITYFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR_lit("AdvertisementAreasEntityFactory"), commonStrings.GET_INSTANCE, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


