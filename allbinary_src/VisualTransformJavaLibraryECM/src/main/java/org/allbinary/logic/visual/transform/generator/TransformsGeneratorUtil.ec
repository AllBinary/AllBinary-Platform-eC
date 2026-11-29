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
// package org.allbinary.logic.visual.transform.generator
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
import "TransformInfoObjectConfigInterface"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "BasicArrayList"
import "StringMaker"
import "TransformInfoDomNode"
import "TransformGeneratorUtil"

public class TransformsGeneratorUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_TransformsGeneratorUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   TransformsGeneratorUtil jinit_TransformsGeneratorUtil_0()
   {
      jinit_JObject_0();
      jfields_TransformsGeneratorUtil();
      {
      }
      return this;
   }
   virtual JString generateComponentsFromObjectConfig_3(JObject abeClientInformation, JObject transformInfoInterface, JString group)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
        JObject transformInfoObjectConfigInterface;
        JString result;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Started Group: ")), JR_ofString(group)), this, JR_lit("generateComponentsFromObjectConfig(2)"));
        }
        transformInfoObjectConfigInterface = ((JObject)((void * (*)(void *))JR_method(transformInfoInterface, "getObjectConfigInterface"))(transformInfoInterface));
        result = this.generateComponentsFromObjectConfig_4(abeClientInformation, transformInfoObjectConfigInterface, transformInfoInterface, group);
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("End Group: ")), JR_ofString(group)), this, JR_lit("generateComponentsFromObjectConfig(2)"));
        }
        return result;
   }
   virtual JString generateComponentsFromObjectConfig_4(JObject abeClientInformation, JObject transformInfoObjectConfigInterface, JObject transformInfoInterface, JString group)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      TransformGeneratorUtil jtemp5;
      LogConfigTypeFactory jtemp6;
        BasicArrayList transformInfoObjectConfigComponentVector;
        int size;
        StringMaker stringBuffer;
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Started Group: ")), JR_ofString(group)), this, JR_lit("generateComponentsFromObjectConfig()"));
        }
        transformInfoObjectConfigComponentVector = ((BasicArrayList)((void * (*)(void *, void *))JR_method(transformInfoObjectConfigInterface, "getTransformsGroup"))(transformInfoObjectConfigInterface, group));
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            stringBuffer.append(JR_lit("Processing "));
            stringBuffer.appendint(transformInfoObjectConfigComponentVector.size());
            stringBuffer.append(JR_lit(" Components Group: "));
            stringBuffer.append(group);
            this.logUtil.putF(stringBuffer.toString(), this, JR_lit("generateComponentsFromObjectConfig()"));
        }
        if (transformInfoObjectConfigComponentVector.size() < 1) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Pages Generated For Template.")));
        }
        size = transformInfoObjectConfigComponentVector.size();
        { int index; for (index = 0; index < size; index++) {
            TransformInfoDomNode transformInfoObjectConfigComponent;
            transformInfoObjectConfigComponent = ((TransformInfoDomNode)(transformInfoObjectConfigComponentVector.get_(index)));
            jtemp5 = TransformGeneratorUtil_getInstance();
            jtemp5.generate_3_AbeClientInformationInterfaceTransformInfoDomNodeTransformInfoInterface(abeClientInformation, transformInfoObjectConfigComponent, transformInfoInterface);
        } }
        jtemp6 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Done Group: ")), JR_ofString(group)), this, JR_lit("generateComponentsFromObjectConfig()"));
        }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("<!-- Generated all template views successfully for View: "));
        stringBuffer.append(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)));
        stringBuffer.append(JR_lit("-->"));
        return stringBuffer.toString();
   }
};

TransformsGeneratorUtil TransformsGeneratorUtil_instance;

void TransformsGeneratorUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformsGeneratorUtil_instance = (TransformsGeneratorUtil { }).jinit_TransformsGeneratorUtil_0();
}

TransformsGeneratorUtil TransformsGeneratorUtil_getInstance()
{
        return (TransformsGeneratorUtil_jclinit(), TransformsGeneratorUtil_instance);
}


