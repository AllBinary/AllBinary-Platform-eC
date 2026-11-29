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
// package org.allbinary.logic.visual.transform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicTransformer"
import "TransformInfoObjectConfigAndManipulatorFactory"
import "TransformInfoObjectConfigInterface"
import "CustomUriResolver"
import "BasicUriResolver"
import "URIResolver"
import "AbeClientInformationInterface"
import "TransformInfoInterface"

public class TransformInfoCustomUriTransformer : BasicTransformer
{
public:
   TransformInfoCustomUriTransformer jinit_TransformInfoCustomUriTransformer_2(JObject abeClientInformation, JObject transformInfoInterface)
   {
      TransformInfoObjectConfigAndManipulatorFactory jtemp1;
      {
        JObject transformInfoObjectConfigInterface;
        jinit_BasicTransformer_2(abeClientInformation, transformInfoInterface);
        jtemp1 = TransformInfoObjectConfigAndManipulatorFactory_getInstance();
        transformInfoObjectConfigInterface = ((JObject)(jtemp1.getInstance2(abeClientInformation, transformInfoInterface)));
        this.setURIResolver(((URIResolver)((CustomUriResolver { }).jinit_CustomUriResolver_2(((JString)((void * (*)(void *))JR_method(transformInfoObjectConfigInterface, "getImportUriPath"))(transformInfoObjectConfigInterface)), ((BasicUriResolver)(this.getURIResolver()))))));
      }
      return this;
   }
};


void TransformInfoCustomUriTransformer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


