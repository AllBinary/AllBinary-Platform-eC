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
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputFeature"
import "Features"

public class InputFeatureFactory : JObject
{
public:
   InputFeature REMOVE_DUPLICATE_KEY_PRESSES;
   InputFeature INPUT_MAPPING;
   InputFeature MULTI_KEY_PRESS;
   InputFeature SINGLE_KEY_REPEAT_PRESS;
   InputFeature SINGLE_KEY_PRESS;

   void jfields_InputFeatureFactory()
   {
    this.REMOVE_DUPLICATE_KEY_PRESSES = (InputFeature { }).jinit_InputFeature_1(JR_lit("Remove Duplicate Key Presses"));
    this.INPUT_MAPPING = (InputFeature { }).jinit_InputFeature_1(JR_lit("Input Mapping"));
    this.MULTI_KEY_PRESS = (InputFeature { }).jinit_InputFeature_1(JR_lit("Multi Key Press"));
    this.SINGLE_KEY_REPEAT_PRESS = (InputFeature { }).jinit_InputFeature_1(JR_lit("Single Key Repeat Press"));
    this.SINGLE_KEY_PRESS = (InputFeature { }).jinit_InputFeature_1(JR_lit("Single Key Press"));
   }
   InputFeatureFactory jinit_InputFeatureFactory_0()
   {
      jinit_JObject_0();
      jfields_InputFeatureFactory();
      {
      }
      return this;
   }
   virtual bool isSingleKeyProcessing()
   {
        Features features;
        features = Features_getInstance();
        if (features.isFeature(this.SINGLE_KEY_REPEAT_PRESS) || features.isFeature(this.SINGLE_KEY_PRESS)) {
            return true;
        } else {
            return false;
        }
   }
};

InputFeatureFactory InputFeatureFactory_instance;

void InputFeatureFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InputFeatureFactory_instance = (InputFeatureFactory { }).jinit_InputFeatureFactory_0();
}

InputFeatureFactory InputFeatureFactory_getInstance()
{
        return (InputFeatureFactory_jclinit(), InputFeatureFactory_instance);
}


