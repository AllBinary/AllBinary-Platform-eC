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
// package org.allbinary.game.gd.resource
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class GDLazyResources : JObject
{
public:
   int * imageResourceWidthArray;
   int * imageResourceHeightArray;
   JString * requiredResourcesBeforeLoadingArray;

   void jfields_GDLazyResources()
   {
    this.imageResourceWidthArray = ((int *) JR_arrayOfInt(sizeof(int), 0));
    this.imageResourceHeightArray = ((int *) JR_arrayOfInt(sizeof(int), 0));
    this.requiredResourcesBeforeLoadingArray = ((JString *) JR_arrayOfRef(0));
   }

   GDLazyResources jinit_GDLazyResources_0()
   {
      jinit_JObject_0();
      jfields_GDLazyResources();
      return this;
   }
};

GDLazyResources GDLazyResources_instance;

void GDLazyResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GDLazyResources_instance = (GDLazyResources { }).jinit_GDLazyResources_0();
}

GDLazyResources GDLazyResources_getInstance()
{
        return (GDLazyResources_jclinit(), GDLazyResources_instance);
}


