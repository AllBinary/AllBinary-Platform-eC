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
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "WeblisketSession"
import "StringValidationUtil"
import "TransformInfoHttpContext"
import "TransformInfoInterface"
import "StoreFrontFactory"
import "StoreFrontInterface"
import "TransformInfoHttpStore"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "HashMap"
import "PageContext"

public class TransformInfoHttpFactory : JObject
{
public:
   TransformInfoHttpFactory jinit_TransformInfoHttpFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void TransformInfoHttpFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject TransformInfoHttpFactory_getInstance2(HashMap propertiesHashMap, PageContext pageContext)
{
      StringValidationUtil jtemp1;
      LogConfigTypeFactory jtemp2;
        LogUtil logUtil;
        logUtil = LogUtil_getInstance();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            WeblisketSession weblisketSession;
            weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(propertiesHashMap, pageContext);
            jtemp1 = StringValidationUtil_getInstance();
            if (!jtemp1.isEmpty(weblisketSession.getStoreName())) {
                JObject storeFrontInterface;
                storeFrontInterface = StoreFrontFactory_getInstance1(weblisketSession.getStoreName());
                if (storeFrontInterface != null) {
                    { JObject jreturnValue = ((JObject)((TransformInfoHttpStore { }).jinit_TransformInfoHttpStore_3_StoreFrontInterfaceHashMapPageContext(storeFrontInterface, propertiesHashMap, pageContext))); JR_pop(&jtry1); return jreturnValue; }
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("No StoreFront with: ")), JR_ofString(weblisketSession.getStoreName()))));
                }
            } else {
                { JObject jreturnValue = ((JObject)((TransformInfoHttpContext { }).jinit_TransformInfoHttpContext_2(propertiesHashMap, pageContext))); JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                logUtil.put(commonStrings.EXCEPTION, JR_lit("TransformInfoFactory"), commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
}


