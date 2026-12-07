/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer.geological.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "GeographicMapCellPositionFactoryInitVisitorInterface"
import "GeologicalGeographicMapCellPosition"
import "AllBinaryTiledLayer"
import "GeographicMapCellPosition"

public class GeologicalGeographicMapCellPositionFactoryInitVisitor : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "GeographicMapCellPositionFactoryInitVisitorInterface") || JObject::jimplements(jname);
   }

   GeologicalGeographicMapCellPositionFactoryInitVisitor jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void visit(AllBinaryTiledLayer tiledLayer, GeographicMapCellPosition cellPosition)
   {
      GeologicalResource jtemp1;
        GeologicalGeographicMapCellPosition geologicalGeographicMapCellPosition;
        geologicalGeographicMapCellPosition = (((GeologicalGeographicMapCellPosition)(cellPosition)));
        jtemp1 = geologicalGeographicMapCellPosition.getGeologicalResource();
        jtemp1.init();
   }
};


void GeologicalGeographicMapCellPositionFactoryInitVisitor_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


