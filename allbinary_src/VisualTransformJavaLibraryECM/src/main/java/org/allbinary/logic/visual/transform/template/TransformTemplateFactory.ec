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
// package org.allbinary.logic.visual.transform.template
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "TransformInfoEntityBuilder"
import "TransformInfoEntity"
import "TransformInfoInterface"
import "TransformInfoObjectFactory"
import "TransformTemplateInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbeClientInformationInterface"
import "HashMap"
import "PageContext"

public class TransformTemplateFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_TransformTemplateFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformTemplateFactory jinit_TransformTemplateFactory_0()
   {
      jinit_JObject_0();
      jfields_TransformTemplateFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance4(JObject abeClientInformation, JString templateName, HashMap propertiesHashMap, PageContext pageContext)
   {
      TransformInfoObjectFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            TransformInfoEntity transformInfoEntity;
            JObject transformInfoInterface;
            transformInfoEntity = TransformInfoEntityBuilder_getInstance();
            transformInfoInterface = transformInfoEntity.get_(templateName, propertiesHashMap, pageContext);
            jtemp1 = TransformInfoObjectFactory_getInstance();
            { JObject jreturnValue = ((JObject)(jtemp1.getInstance2(abeClientInformation, transformInfoInterface))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed To Get Instance");
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPERFACTORYERROR)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_concat(JR_ofString(error), JR_ofString(templateName))), JR_ofString(JR_lit("->TemplateFactory"))), this, JR_lit("getInstance(viewName, HashMap, PageContext)"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

TransformTemplateFactory TransformTemplateFactory_instance;

void TransformTemplateFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformTemplateFactory_instance = (TransformTemplateFactory { }).jinit_TransformTemplateFactory_0();
}

TransformTemplateFactory TransformTemplateFactory_getInstance()
{
        return (TransformTemplateFactory_jclinit(), TransformTemplateFactory_instance);
}


