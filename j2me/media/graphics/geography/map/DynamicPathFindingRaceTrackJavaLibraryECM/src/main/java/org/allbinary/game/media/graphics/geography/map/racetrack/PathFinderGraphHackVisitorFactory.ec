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
import "PathFinderGraphHackVisitor"
import "PathFinderGraphVisitorBase"
import "BasicGeographicMap"

public class PathFinderGraphHackVisitorFactory : PathFinderGraphVisitorFactoryBase
{
public:
   int edgeMinimum;
   int minPathWeight;
   int maxPathWeight;
   PathFinderGraphHackVisitorFactory jinit_PathFinderGraphHackVisitorFactory_3(int edgeMinimum, int minPathWeight, int maxPathWeight)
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
        return (PathFinderGraphHackVisitor { }).jinit_PathFinderGraphHackVisitor_4(geographicMapInterface, this.edgeMinimum, this.minPathWeight, this.maxPathWeight);
   }
};


void PathFinderGraphHackVisitorFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


