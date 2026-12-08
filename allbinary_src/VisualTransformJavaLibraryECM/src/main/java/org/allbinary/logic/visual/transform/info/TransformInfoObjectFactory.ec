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
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "CommonStrings"
import "TransformInfoInterface"
import "AbeFactory"
import "TransformInterface"
import "StringMaker"
import "LicensingException"
import "AbeClientInformationInterface"

public class TransformInfoObjectFactory : JObject
{
public:
   LogUtil logUtil;

   void jfields_TransformInfoObjectFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformInfoObjectFactory jinit_TransformInfoObjectFactory_0()
   {
      jinit_JObject_0();
      jfields_TransformInfoObjectFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      AbeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject * params;
            JClass * classes;
            JObject anyType;
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.TAGHELPERFACTORY)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Creating View: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, commonStrings.GET_INSTANCE);
            }
            params = ((JObject *) JR_newArray(sizeof(JObject), 1));
            classes = ((JClass *) JR_newArray(sizeof(JClass), 1));
            classes[0] = JR_classOf(class(JObject));
            params[0] = ((JObject)(transformInfoInterface));
            jtemp2 = AbeFactory_getInstance();
            anyType = ((JObject)(jtemp2.getInstance4(abeClientInformation, ((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getObjectFile"))(transformInfoInterface)), (void *)(classes), (void *)(params))));
            if (anyType == null) {
                if (transformInfoInterface != null) {
                    StringMaker stringBuffer;
                    stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                    stringBuffer.append(JR_lit("\nNo Such View Name: "));
                    stringBuffer.append(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)));
                    stringBuffer.append(JR_lit("\nNo Such View Object: "));
                    stringBuffer.append(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getObjectFile"))(transformInfoInterface)));
                    JR_throw((Exception { }).jinit_Exception_1(stringBuffer.toString()));
                } else {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such View Object since transformInfo is null")));
                }
            }
            { JObject jreturnValue = anyType; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(LicensingException))) {
            LicensingException e = (LicensingException)jcaught1;
            JString error;
            error = JR_lit("Failed To Get Instance: ");
            if (transformInfoInterface != null) {
                error = JR_concat(JR_ofString(error), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface))));
            }
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(error, this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed To Get Instance: ");
            if (transformInfoInterface != null) {
                error = JR_concat(JR_ofString(error), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface))));
            }
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.TAGHELPERFACTORYERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(error, this, commonStrings.GET_INSTANCE, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

TransformInfoObjectFactory TransformInfoObjectFactory_instance;

void TransformInfoObjectFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoObjectFactory_instance = (TransformInfoObjectFactory { }).jinit_TransformInfoObjectFactory_0();
}

TransformInfoObjectFactory TransformInfoObjectFactory_getInstance()
{
        return (TransformInfoObjectFactory_jclinit(), TransformInfoObjectFactory_instance);
}


