/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ThreedResources : JObject
{
public:

   ThreedResources jinit_ThreedResources_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void add()
   {
   }
};

ThreedResources ThreedResources_threedResources;

void ThreedResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ThreedResources_threedResources = (ThreedResources { }).jinit_ThreedResources_0();
}

ThreedResources ThreedResources_getThreedResources()
{
        return (ThreedResources_jclinit(), ThreedResources_threedResources);
}


