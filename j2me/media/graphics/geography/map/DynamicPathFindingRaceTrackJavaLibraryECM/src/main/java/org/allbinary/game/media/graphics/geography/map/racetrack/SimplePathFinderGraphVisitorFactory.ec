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
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PathFinderGraphVisitorFactoryBase"
import "BasePathFinderGraphVisitor"
import "PathFinderGraphVisitorBase"
import "BasicGeographicMap"

public class SimplePathFinderGraphVisitorFactory : PathFinderGraphVisitorFactoryBase
{
public:
   int edgeMinimum;
   int minPathWeight;
   int maxPathWeight;
   SimplePathFinderGraphVisitorFactory jinit_SimplePathFinderGraphVisitorFactory_3(int edgeMinimum, int minPathWeight, int maxPathWeight)
   {
      jinit_PathFinderGraphVisitorFactoryBase_0();
      {
        this.edgeMinimum = edgeMinimum;
        this.minPathWeight = minPathWeight;
        this.maxPathWeight = maxPathWeight;
      }
      return this;
   }
   virtual PathFinderGraphVisitorBase getInstance1(BasicGeographicMap geographicMapInterface)
   {
        return (BasePathFinderGraphVisitor { }).jinit_BasePathFinderGraphVisitor_4(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight);
   }
};


void SimplePathFinderGraphVisitorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


