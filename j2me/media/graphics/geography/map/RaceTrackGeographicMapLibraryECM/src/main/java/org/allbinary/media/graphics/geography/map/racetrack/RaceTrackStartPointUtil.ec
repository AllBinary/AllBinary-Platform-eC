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
// package org.allbinary.media.graphics.geography.map.racetrack
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "PathFindingNode"
import "GeographicMapCellPosition"
import "GPoint"
import "PointFactory"
import "BasicGeographicMap"
import "PathFindingInfo"

public class RaceTrackStartPointUtil : JObject
{
public:

   RaceTrackStartPointUtil jinit_RaceTrackStartPointUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void RaceTrackStartPointUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

GPoint RaceTrackStartPointUtil_get_(BasicGeographicMap geographicMapInterface, PathFindingInfo pathFindingInfo, int index)
{
      PointFactory jtemp1;
      AllBinaryTiledLayer jtemp2;
        BasicArrayList list;
        PathFindingNode startPathFindingNode;
        GeographicMapCellPosition geographicMapCellPosition;
        GPoint point;
        list = pathFindingInfo.getStartPathFindingNodeList();
        startPathFindingNode = ((PathFindingNode)(list.get_(index)));
        geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
        point = geographicMapCellPosition.getPoint();
        jtemp2 = geographicMapInterface.getAllBinaryTiledLayer();
        jtemp1 = PointFactory_getInstance();
        return jtemp1.createXY(point.getX(), point.getY() + jtemp2.getHalfCellHeight());
}


