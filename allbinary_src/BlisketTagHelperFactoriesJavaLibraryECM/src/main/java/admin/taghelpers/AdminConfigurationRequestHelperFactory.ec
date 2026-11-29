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
import "TagHelperFactory"
import "LogUtil"
import "AdminConfigurationRequestHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "PageContext"
import "LicensingException"

public class AdminConfigurationRequestHelperFactory : TagHelperFactory
{
public:
   LogUtil logUtil;

   void jfields_AdminConfigurationRequestHelperFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   AdminConfigurationRequestHelperFactory jinit_AdminConfigurationRequestHelperFactory_0()
   {
      jinit_TagHelperFactory_0();
      jfields_AdminConfigurationRequestHelperFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance2(HashMap hashMap, PageContext pageContext)
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { JObject jreturnValue = (AdminConfigurationRequestHelper { }).jinit_AdminConfigurationRequestHelper_2(hashMap, pageContext); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.TAGHELPERFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void AdminConfigurationRequestHelperFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


