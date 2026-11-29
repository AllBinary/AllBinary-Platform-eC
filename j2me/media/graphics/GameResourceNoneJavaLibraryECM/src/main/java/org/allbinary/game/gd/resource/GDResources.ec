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

public class GDResources : JObject
{
public:
   JString * resourceStringArray;
   int currentLayoutRequiredTotal;

   void jfields_GDResources()
   {
    this.resourceStringArray = ((JString *) JR_arrayOfRef(0));
   }

   GDResources jinit_GDResources_0()
   {
      jinit_JObject_0();
      jfields_GDResources();
      return this;
   }
};

GDResources GDResources_instance;

void GDResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GDResources_instance = (GDResources { }).jinit_GDResources_0();
}

GDResources GDResources_getInstance()
{
        return (GDResources_jclinit(), GDResources_instance);
}


