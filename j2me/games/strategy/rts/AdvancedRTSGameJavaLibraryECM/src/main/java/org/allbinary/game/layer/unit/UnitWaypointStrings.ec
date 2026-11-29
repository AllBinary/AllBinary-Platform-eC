/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer.unit
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommonLabels"

public class UnitWaypointStrings : JObject
{
public:
   JString PATHING;
   JString WANDERING;
   JString THINKING;
   JString THINKING_ABOUT_TARGET;
   JString TARGET;
   JString KILL;
   JString STOP;
   JString WAYPOINT_DESTROYED_SHORT;
   JString WAYPOINT_DESTROYED;
   JString ALL_VISITED_SHORT;
   JString ALL_VISITED;
   JString ALREADY_THERE_SHORT;
   JString ALREADY_THERE;
   JString NEXT_PATH_NODE;
   JString _ALL_VISITED_SHORT_;
   JString _ALREADY_THERE_SHORT_;
   JString VISITED_MOST_OF_THE_PATH;
   JString RETURNING_AS_WAYPOINT_PATH_LIST;

   void jfields_UnitWaypointStrings()
   {
      CommonLabels jtemp1;
    this.PATHING = JR_lit("Pathing");
    this.WANDERING = JR_lit("Order?");
    this.THINKING = JR_lit("Thinking");
    this.THINKING_ABOUT_TARGET = JR_lit("Hmmm");
    this.TARGET = JR_lit("Target");
    this.KILL = JR_lit("Kill!");
    this.STOP = JR_lit("Stop");
    this.WAYPOINT_DESTROYED_SHORT = JR_lit("Uh Oh");
    this.WAYPOINT_DESTROYED = JR_lit("Waypoint Destroyed");
    this.ALL_VISITED_SHORT = JR_lit("Arrived");
    this.ALL_VISITED = JR_lit("All Visited");
    this.ALREADY_THERE_SHORT = JR_lit("Again?");
    this.ALREADY_THERE = JR_lit("Already There");
    jtemp1 = CommonLabels_getInstance();
    this.NEXT_PATH_NODE = JR_concat(JR_ofString(jtemp1.NEXT), JR_ofString(JR_lit(" Path Node")));
    this._ALL_VISITED_SHORT_ = JR_lit(" Arrived");
    this._ALREADY_THERE_SHORT_ = JR_lit(" Again?");
    this.VISITED_MOST_OF_THE_PATH = JR_lit(" visited most of the path");
    this.RETURNING_AS_WAYPOINT_PATH_LIST = JR_lit(" returning as waypointPathsList was runningWaypointPathList");
   }

   UnitWaypointStrings jinit_UnitWaypointStrings_0()
   {
      jinit_JObject_0();
      jfields_UnitWaypointStrings();
      return this;
   }
};

UnitWaypointStrings UnitWaypointStrings_instance;

void UnitWaypointStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   UnitWaypointStrings_instance = (UnitWaypointStrings { }).jinit_UnitWaypointStrings_0();
}

UnitWaypointStrings UnitWaypointStrings_getInstance()
{
        return (UnitWaypointStrings_jclinit(), UnitWaypointStrings_instance);
}


