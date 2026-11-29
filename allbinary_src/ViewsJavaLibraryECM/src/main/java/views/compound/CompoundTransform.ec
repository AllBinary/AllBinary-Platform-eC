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
// package views.compound
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbTransformer"
import "LogUtil"
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "StoreUriResolver"
import "BasicUriResolver"
import "URIResolver"
import "CompoundContextTransformInfoObjectConfig"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "InputStream"
import "TransformInfoInterface"

public class CompoundTransform : AbTransformer
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;

   void jfields_CompoundTransform()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   CompoundTransform jinit_CompoundTransform_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp3;
      {
        CompoundContextTransformInfoObjectConfig objectConfig;
        InputStream templateInputStream;
        jinit_AbTransformer_1(transformInfoInterface);
        jfields_CompoundTransform();
        this.setURIResolver(((URIResolver)((StoreUriResolver { }).jinit_StoreUriResolver_2(this.getTransformInfoInterface(), ((BasicUriResolver)(this.getURIResolver()))))));
        
        
        objectConfig = (CompoundContextTransformInfoObjectConfig { }).jinit_CompoundContextTransformInfoObjectConfig_3(this.abeClientInformation, this.getTransformInfoInterface(), ((Document)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(this.getTransformInfoInterface(), "getObjectConfigInterface"))(this.getTransformInfoInterface())), "toXmlDoc"))(((JObject)((void * (*)(void *))JR_method(this.getTransformInfoInterface(), "getObjectConfigInterface"))(this.getTransformInfoInterface())))));
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("\nObjectConfig: \n")), JR_ofString(objectConfig.toString())), this, this.commonStrings.CONSTRUCTOR);
        }
        templateInputStream = objectConfig.createInputStream();
        this.setInputStream(templateInputStream);
      }
      return this;
   }
};


void CompoundTransform_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


