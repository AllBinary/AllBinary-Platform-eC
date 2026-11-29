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
import "TagHelper"
import "PaymentProcessorComponent"
import "TransformInfoHttpFactory"
import "TransformInfoHttpInterface"
import "HashMap"
import "PageContext"

public class PaymentProcessHelper : TagHelper
{
public:
   PaymentProcessorComponent paymentProcessorComponent;
   PaymentProcessHelper jinit_PaymentProcessHelper_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      jinit_TagHelper_0();
      {
        JObject transformInfoInterface;
        transformInfoInterface = ((JObject)(TransformInfoHttpFactory_getInstance2(propertiesHashMap, pageContext)));
        this.paymentProcessorComponent = (PaymentProcessorComponent { }).jinit_PaymentProcessorComponent_1(transformInfoInterface);
      }
      return this;
   }
   virtual JString process()
   {
        return this.paymentProcessorComponent.view();
   }
};


void PaymentProcessHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


