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
import "TransformInfoHttpStore"
import "HashMap"
import "PageContext"
import "TransformInfoObjectConfigNoManipulationFactory"

public class TransformInfoHttpStoreNoManipulation : TransformInfoHttpStore
{
public:
   TransformInfoHttpStoreNoManipulation jinit_TransformInfoHttpStoreNoManipulation_2(HashMap propertiesHashMap, PageContext pageContext)
   {
      {
        jinit_TransformInfoHttpStore_2(propertiesHashMap, pageContext);
      }
      return this;
   }
   virtual void setObjectConfigFile(JString value)
   {
      TransformInfoObjectConfigNoManipulationFactory jtemp1;
        this.setObjectConfigFileName(value);
        jtemp1 = TransformInfoObjectConfigNoManipulationFactory_getInstance();
        this.setObjectConfigInterface(jtemp1.getInstance2(this, this.getObjectConfigFilePath()));
   }
   virtual void setObjectConfig(JString value)
   {
        JR_throw((Exception { }).jinit_Exception_1(JR_lit("Should not set from config")));
   }
};


void TransformInfoHttpStoreNoManipulation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


