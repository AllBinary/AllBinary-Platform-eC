/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.platform
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "ABHashtable"

public class ThreedObjResources : JObject
{
public:
   ABHashtable hashtable;

   void jfields_ThreedObjResources()
   {
      StdUtil jtemp1;
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
   }

   ThreedObjResources jinit_ThreedObjResources_0()
   {
      jinit_JObject_0();
      jfields_ThreedObjResources();
      return this;
   }
   virtual JString get_(JString resourceName)
   {
        JString resourceName2;
        resourceName2 = ((JString)(this.hashtable.get_(resourceName)));
        if (resourceName2 != null) {
            return resourceName2;
        }
        return resourceName;
   }
};

ThreedObjResources ThreedObjResources_instance;

void ThreedObjResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThreedObjResources_instance = (ThreedObjResources { }).jinit_ThreedObjResources_0();
}

ThreedObjResources ThreedObjResources_getInstance()
{
        return (ThreedObjResources_jclinit(), ThreedObjResources_instance);
}


