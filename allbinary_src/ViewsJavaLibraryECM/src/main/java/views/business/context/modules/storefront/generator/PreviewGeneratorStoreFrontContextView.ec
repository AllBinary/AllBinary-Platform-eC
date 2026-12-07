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
import "GeneratorStoreFrontContextView"
import "LogUtil"
import "TransformInfoInterface"
import "TransformInfoHttpInterface"
import "TransformInfoData"
import "CommonSeps"
import "TransformInfosData"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class PreviewGeneratorStoreFrontContextView : GeneratorStoreFrontContextView
{
public:
   LogUtil logUtil;

   void jfields_PreviewGeneratorStoreFrontContextView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   PreviewGeneratorStoreFrontContextView jinit_PreviewGeneratorStoreFrontContextView_1(JObject transformInfoInterface)
   {
      {
        jinit_GeneratorStoreFrontContextView_1(transformInfoInterface);
        jfields_PreviewGeneratorStoreFrontContextView();
      }
      return this;
   }
   virtual JString view()
   {
      HashMap jtemp1;
      TransformInfoData jtemp2;
      CommonSeps jtemp3;
      TransformInfosData jtemp4;
      TransformInfosData jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject httpTransformInfoInterface;
            httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
            jtemp3 = CommonSeps_getInstance();
            jtemp4 = TransformInfosData_getInstance();
            jtemp2 = TransformInfoData_getInstance();
            jtemp1 = ((HashMap)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPropertiesHashMap"))(httpTransformInfoInterface));
            jtemp1.put(jtemp2.PARTIAL, JR_concat(JR_ofString(jtemp3.SPACE), JR_ofString(jtemp4.PREVIEW)));
            jtemp5 = TransformInfosData_getInstance();
            { JString jreturnValue = this.view_1(jtemp5.PREVIEW); JR_pop(&jtry1); return jreturnValue; }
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


void PreviewGeneratorStoreFrontContextView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


