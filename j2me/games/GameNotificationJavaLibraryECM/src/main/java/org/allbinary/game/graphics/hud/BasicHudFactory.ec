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
// package org.allbinary.game.graphics.hud
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class BasicHudFactory : JObject
{
public:
   JString DIRECTION_EXCEPTION;
   int VERTICAL;
   int HORIZONTAL;
   int BOTTOMLEFT;
   int BOTTOMRIGHT;
   int TOPLEFT;
   int TOPRIGHT;
   int BOTTOMCENTER;
   int TOPCENTER;
   int ABSOLUTE;

   void jfields_BasicHudFactory()
   {
    this.DIRECTION_EXCEPTION = JR_lit("Only Horizontal Direction is Allowed Currently");
    this.VERTICAL = 0;
    this.HORIZONTAL = 1;
    this.BOTTOMLEFT = 0;
    this.BOTTOMRIGHT = 1;
    this.TOPLEFT = 2;
    this.TOPRIGHT = 3;
    this.BOTTOMCENTER = 4;
    this.TOPCENTER = 5;
    this.ABSOLUTE = 6;
   }
   BasicHudFactory jinit_BasicHudFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicHudFactory();
      {
      }
      return this;
   }
};

BasicHudFactory BasicHudFactory_instance;

void BasicHudFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicHudFactory_instance = (BasicHudFactory { }).jinit_BasicHudFactory_0();
}

BasicHudFactory BasicHudFactory_getInstance()
{
        return (BasicHudFactory_jclinit(), BasicHudFactory_instance);
}


