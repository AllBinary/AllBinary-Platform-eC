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
// package views.business.context.modules.storefront.customizer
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
import "CustomizerUtil"
import "BasicArrayList"
import "TransformInfo"
import "StringUtil"
import "AbeClientInformationInterface"
import "TransformInfoInterface"
import "TransformGeneratorUtil"

public class StoreCustomizerComponentUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_StoreCustomizerComponentUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }
   StoreCustomizerComponentUtil jinit_StoreCustomizerComponentUtil_0()
   {
      jinit_JObject_0();
      jfields_StoreCustomizerComponentUtil();
      {
      }
      return this;
   }
   virtual JString generate_2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      StringUtil jtemp3;
        CustomizerUtil customizerUtil;
        BasicArrayList allCustomizedViews;
        int size;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Generating Modified Views For: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("generateModifiedViews()"));
        }
        customizerUtil = CustomizerUtil_getInstance();
        allCustomizedViews = customizerUtil.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface);
        size = allCustomizedViews.size();
        { int index; for (index = 0; index < size; index++) {
            TransformInfo nextTransformInfoInterface;
            BasicArrayList allViewsToBeModified;
            nextTransformInfoInterface = ((TransformInfo)(allCustomizedViews.get_(index)));
            allViewsToBeModified = customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize(transformInfoInterface, nextTransformInfoInterface);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View or component that was modified by a Customizer: ")), JR_ofString(nextTransformInfoInterface.getName())), this, JR_lit("generateModifiedViews()"));
            }
            this.generate_3(abeClientInformation, transformInfoInterface, allViewsToBeModified);
        } }
        jtemp3 = StringUtil_getInstance();
        return jtemp3.EMPTY_STRING;
   }
   void generate_3(JObject abeClientInformation, JObject transformInfoInterface, BasicArrayList allViewsToBeModifiedVector)
   {
      LogConfigTypeFactory jtemp4;
      TransformGeneratorUtil jtemp5;
        CustomizerUtil customizerUtil;
        int size;
        customizerUtil = CustomizerUtil_getInstance();
        size = allViewsToBeModifiedVector.size();
        { int index; for (index = 0; index < size; index++) {
            TransformInfo nextTransformInfoInterface;
            JObject specifiedTransformInfoInterface;
            nextTransformInfoInterface = ((TransformInfo)(allViewsToBeModifiedVector.get_(index)));
            specifiedTransformInfoInterface = customizerUtil.getTransformInfoInterfaceToCustomize(transformInfoInterface, nextTransformInfoInterface);
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Retrieved: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(specifiedTransformInfoInterface, "getName"))(specifiedTransformInfoInterface)))), this, JR_lit("generateModifiedViews()"));
            }
            jtemp5 = TransformGeneratorUtil_getInstance();
            jtemp5.generate_3_AbeClientInformationInterfaceTransformInfoInterfaceTransformInfoInterface(abeClientInformation, nextTransformInfoInterface, specifiedTransformInfoInterface);
        } }
   }
};

StoreCustomizerComponentUtil StoreCustomizerComponentUtil_instance;

void StoreCustomizerComponentUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreCustomizerComponentUtil_instance = (StoreCustomizerComponentUtil { }).jinit_StoreCustomizerComponentUtil_0();
}

StoreCustomizerComponentUtil StoreCustomizerComponentUtil_getInstance()
{
        return (StoreCustomizerComponentUtil_jclinit(), StoreCustomizerComponentUtil_instance);
}


