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
// package org.allbinary.media.graphics.geography.pathfinding
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "SimpleGeographicMapCellPositionFactory"
import "GeographicMapCellPosition"
import "StringMaker"
import "CommonLabels"
import "CommonSeps"

public class PathFindingNode : JObject
{
public:
   JObject parent;
   GeographicMapCellPosition geographicMapCellPosition;

   void jfields_PathFindingNode()
   {
      NullUtil jtemp1;
    jtemp1 = NullUtil_getInstance();
    this.parent = jtemp1.NULL_OBJECT;
    this.geographicMapCellPosition = (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION);
   }
   PathFindingNode jinit_PathFindingNode_2(JObject parent, GeographicMapCellPosition geographicMapCellPosition)
   {
      jinit_JObject_0();
      jfields_PathFindingNode();
      {
        this.parent = parent;
        this.setGeographicMapCellPositionP(geographicMapCellPosition);
        if (this.geographicMapCellPosition == (SimpleGeographicMapCellPositionFactory_jclinit(), SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No GeographicMapCellPosition")));
        }
      }
      return this;
   }
   virtual PathFindingNode getParentP()
   {
        return ((PathFindingNode)(this.parent));
   }
   virtual void setGeographicMapCellPositionP(GeographicMapCellPosition geographicMapCellPosition)
   {
        this.geographicMapCellPosition = geographicMapCellPosition;
   }
   virtual JString toString()
   {
      CommonLabels jtemp3;
      CommonSeps jtemp4;
        StringMaker stringBuffer;
        PathFindingNode pathFindingNode;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        
        stringBuffer.append(JR_getClass(this).getName());
        jtemp3 = CommonLabels_getInstance();
        stringBuffer.append(jtemp3.COLON_SEP);
        stringBuffer.append(JR_lit(" Path: "));
        stringBuffer.append(this.geographicMapCellPosition.toString());
        pathFindingNode = this.getParentP();
        while (pathFindingNode != null) {
            stringBuffer.append(pathFindingNode.geographicMapCellPosition.toString());
            jtemp4 = CommonSeps_getInstance();
            stringBuffer.append(jtemp4.SPACE);
            pathFindingNode = pathFindingNode.getParentP();
        }
        return stringBuffer.toString();
   }
};


void PathFindingNode_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


