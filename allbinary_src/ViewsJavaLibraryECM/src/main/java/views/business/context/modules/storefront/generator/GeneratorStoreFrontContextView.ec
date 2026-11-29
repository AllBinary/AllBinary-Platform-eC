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
// package views.business.context.modules.storefront.generator
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoInterface"
import "TransformsGeneratorUtil"
import "StringUtil"
import "TransformInfosData"

public class GeneratorStoreFrontContextView : HttpStoreComponentView
{
public:
   LogUtil logUtil;

   void jfields_GeneratorStoreFrontContextView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GeneratorStoreFrontContextView jinit_GeneratorStoreFrontContextView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_GeneratorStoreFrontContextView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual JString view_1(JString group)
   {
      TransformsGeneratorUtil jtemp2;
      LogConfigTypeFactory jtemp3;
      StringUtil jtemp4;
        JString result;
        jtemp2 = TransformsGeneratorUtil_getInstance();
        result = jtemp2.generateComponentsFromObjectConfig_3(this.abeClientInformation, this.getTransformInfoInterface(), group);
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.JSPEXTRAOUTPUT)) {
            return result;
        } else {
            jtemp4 = StringUtil_getInstance();
            return jtemp4.EMPTY_STRING;
        }
   }
   virtual JString view()
   {
      TransformInfosData jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp5 = TransformInfosData_getInstance();
            { JString jreturnValue = this.view_1(jtemp5.ALL); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void GeneratorStoreFrontContextView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


