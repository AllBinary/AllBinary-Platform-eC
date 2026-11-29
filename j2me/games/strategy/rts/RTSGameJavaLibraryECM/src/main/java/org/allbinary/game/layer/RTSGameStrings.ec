/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class RTSGameStrings : JObject
{
public:
   JString DRAG_TO_SPOT;
   JString NOT_YOURS;
   JString NEW_UNIT;
   JString NEW_WAYPOINT;
   JString BUILDING;
   JString UPGRADE;
   JString DOWNGRADE;
   JString NO_MONEY;
   JString SPOT_TAKEN;
   JString BUILDING_COLLISION;
   JString STRUCTURE_TO_CLOSE;
   JString MAP_EDGE;
   JString ROAD_COLLISION;
   JString SELECT_BUILD_SPOT;
   JString BUILD_ON_PATH;
   JString DRAGGABLE;

   void jfields_RTSGameStrings()
   {
    this.DRAG_TO_SPOT = JR_lit("Please Drag");
    this.NOT_YOURS = JR_lit("Not Yours");
    this.NEW_UNIT = JR_lit("New Unit");
    this.NEW_WAYPOINT = JR_lit("New Waypoint");
    this.BUILDING = JR_lit("Building");
    this.UPGRADE = JR_lit("Upgrading");
    this.DOWNGRADE = JR_lit("Downgrading");
    this.NO_MONEY = JR_lit("Not Enough Money");
    this.SPOT_TAKEN = JR_lit("Spot Taken");
    this.BUILDING_COLLISION = JR_lit("Building Collision");
    this.STRUCTURE_TO_CLOSE = JR_lit("Building To Close");
    this.MAP_EDGE = JR_lit("Map Edge");
    this.ROAD_COLLISION = JR_lit("Road Collision");
    this.SELECT_BUILD_SPOT = JR_lit("Select Build Spot");
    this.BUILD_ON_PATH = JR_lit("Not On Path");
    this.DRAGGABLE = JR_lit("Draggable");
   }

   RTSGameStrings jinit_RTSGameStrings_0()
   {
      jinit_JObject_0();
      jfields_RTSGameStrings();
      return this;
   }
};

RTSGameStrings RTSGameStrings_instance;

void RTSGameStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RTSGameStrings_instance = (RTSGameStrings { }).jinit_RTSGameStrings_0();
}

RTSGameStrings RTSGameStrings_getInstance()
{
        return (RTSGameStrings_jclinit(), RTSGameStrings_instance);
}


