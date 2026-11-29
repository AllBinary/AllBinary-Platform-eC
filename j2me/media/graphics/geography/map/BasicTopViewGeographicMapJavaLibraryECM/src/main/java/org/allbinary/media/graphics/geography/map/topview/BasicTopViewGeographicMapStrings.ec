/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media.graphics.geography.map.topview
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BasicTopViewGeographicMapStrings : JObject
{
public:
   JString DEFAULT;
   JString OTHER;
   JString WALL;
   JString OFF_MAP;
   JString FLOOR;
   JString DOOR;
   JString STAIRS_UP;
   JString STAIRS_DOWN;

   void jfields_BasicTopViewGeographicMapStrings()
   {
    this.DEFAULT = JR_lit("Default");
    this.OTHER = JR_lit("Other");
    this.WALL = JR_lit("Wall");
    this.OFF_MAP = JR_lit("OffMap");
    this.FLOOR = JR_lit("Floor");
    this.DOOR = JR_lit("Door");
    this.STAIRS_UP = JR_lit("StairsUp");
    this.STAIRS_DOWN = JR_lit("StairsDown");
   }

   BasicTopViewGeographicMapStrings jinit_BasicTopViewGeographicMapStrings_0()
   {
      jinit_JObject_0();
      jfields_BasicTopViewGeographicMapStrings();
      return this;
   }
};

BasicTopViewGeographicMapStrings BasicTopViewGeographicMapStrings_instance;

void BasicTopViewGeographicMapStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicTopViewGeographicMapStrings_instance = (BasicTopViewGeographicMapStrings { }).jinit_BasicTopViewGeographicMapStrings_0();
}

BasicTopViewGeographicMapStrings BasicTopViewGeographicMapStrings_getInstance()
{
        return (BasicTopViewGeographicMapStrings_jclinit(), BasicTopViewGeographicMapStrings_instance);
}


