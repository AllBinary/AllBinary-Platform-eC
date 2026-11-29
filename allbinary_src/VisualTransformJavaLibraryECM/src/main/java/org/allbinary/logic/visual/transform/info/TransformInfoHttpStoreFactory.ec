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
import "TransformInfoFactoryInterface"
import "TransformInfoHttpStore"
import "TransformInfoInterface"
import "HashMap"
import "PageContext"

public class TransformInfoHttpStoreFactory : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoFactoryInterface") || JObject::jimplements(jname);
   }
   TransformInfoHttpStoreFactory jinit_TransformInfoHttpStoreFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JObject getInstance3(HashMap databaseHashMap, HashMap propertiesHashMap, PageContext pageContext)
   {
        return (TransformInfoHttpStore { }).jinit_TransformInfoHttpStore_3_HashMapHashMapPageContext(databaseHashMap, propertiesHashMap, pageContext);
   }
};

TransformInfoHttpStoreFactory TransformInfoHttpStoreFactory_instance;

void TransformInfoHttpStoreFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformInfoHttpStoreFactory_instance = (TransformInfoHttpStoreFactory { }).jinit_TransformInfoHttpStoreFactory_0();
}

TransformInfoHttpStoreFactory TransformInfoHttpStoreFactory_getInstance()
{
        return (TransformInfoHttpStoreFactory_jclinit(), TransformInfoHttpStoreFactory_instance);
}


