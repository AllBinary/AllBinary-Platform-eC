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
// package org.allbinary.data.tables.user.quoterequest
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "QuoteRequestEntity"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class QuoteRequestEntityFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_QuoteRequestEntityFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   QuoteRequestEntityFactory jinit_QuoteRequestEntityFactory_0()
   {
      jinit_JObject_0();
      jfields_QuoteRequestEntityFactory();
      {
      }
      return this;
   }
   virtual QuoteRequestEntity getQuoteRequestEntityInstance()
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { QuoteRequestEntity jreturnValue = (QuoteRequestEntity { }).jinit_QuoteRequestEntity_0(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.ENTITYFACTORYERROR)) {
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

QuoteRequestEntityFactory QuoteRequestEntityFactory_instance;

void QuoteRequestEntityFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   QuoteRequestEntityFactory_instance = (QuoteRequestEntityFactory { }).jinit_QuoteRequestEntityFactory_0();
}

QuoteRequestEntityFactory QuoteRequestEntityFactory_getInstance()
{
        return (QuoteRequestEntityFactory_jclinit(), QuoteRequestEntityFactory_instance);
}


