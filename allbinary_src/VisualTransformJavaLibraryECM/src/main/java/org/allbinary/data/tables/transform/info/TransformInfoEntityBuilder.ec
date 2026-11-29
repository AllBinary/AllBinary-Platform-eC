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
// package org.allbinary.data.tables.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformInfoEntityFactory"
import "TransformInfoObjectConfigGeneratorFactory"
import "TransformInfoObjectConfigAndManipulatorFactory"
import "TransformInfoHttpStoreFactory"
import "TransformInfoEntity"

public class TransformInfoEntityBuilder : JObject
{
public:

   TransformInfoEntityBuilder jinit_TransformInfoEntityBuilder_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void TransformInfoEntityBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

TransformInfoEntity TransformInfoEntityBuilder_getInstance()
{
        return TransformInfoEntityFactory_getInstance3(TransformInfoObjectConfigGeneratorFactory_getInstance(), TransformInfoObjectConfigAndManipulatorFactory_getInstance(), TransformInfoHttpStoreFactory_getInstance());
}


