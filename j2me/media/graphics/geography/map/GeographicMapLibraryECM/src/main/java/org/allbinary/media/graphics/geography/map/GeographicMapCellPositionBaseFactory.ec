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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicGeographicMapCellPositionFactory"
import "BasicGeographicMap"

public class GeographicMapCellPositionBaseFactory : JObject
{
public:

   GeographicMapCellPositionBaseFactory jinit_GeographicMapCellPositionBaseFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual BasicGeographicMapCellPositionFactory getInstance1(BasicGeographicMap geographicMapInterface)
   {
        return (BasicGeographicMapCellPositionFactory { }).jinit_BasicGeographicMapCellPositionFactory_1(geographicMapInterface);
   }
};


void GeographicMapCellPositionBaseFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


