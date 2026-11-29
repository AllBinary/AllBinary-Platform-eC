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
// package org.allbinary.game.layer.waypoint
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicGameResources"
import "StringUtil"
import "GameGraphicsResourceUtil"

public class FlagGameResources : BasicGameResources
{
public:
   JString NAME;
   JString RESOURCE_ICON_ANIMATION;
   JString RESOURCE_ICON_BUILD;
   JString RESOURCE_ICON;
   JString ICON_SIZE;

   void jfields_FlagGameResources()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
      StringUtil jtemp4;
    jtemp1 = StringUtil_getInstance();
    this.NAME = jtemp1.EMPTY_STRING;
    jtemp2 = StringUtil_getInstance();
    this.RESOURCE_ICON_ANIMATION = jtemp2.EMPTY_STRING;
    jtemp3 = StringUtil_getInstance();
    this.RESOURCE_ICON_BUILD = jtemp3.EMPTY_STRING;
    jtemp4 = StringUtil_getInstance();
    this.RESOURCE_ICON = jtemp4.EMPTY_STRING;
    this.ICON_SIZE = JR_lit("_64_by_64.png");
   }
   FlagGameResources jinit_FlagGameResources_0()
   {
      jinit_BasicGameResources_0();
      jfields_FlagGameResources();
      {
      }
      return this;
   }
   virtual void append(JString ROOT, JString sizeString)
   {
      GameGraphicsResourceUtil jtemp5;
        JString string;
        BasicGameResources::append(ROOT, sizeString);
        jtemp5 = GameGraphicsResourceUtil_getInstance();
        string = jtemp5.getName();
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).delete_(0, (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).length());
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(ROOT);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append((FlagGameResources_jclinit(), FlagGameResources_DESTROY));
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(string);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(sizeString);
        this.RESOURCE_DESTROY = (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).toString();
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).delete_(0, (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).length());
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append((FlagGameResources_jclinit(), FlagGameResources_ICON));
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(ROOT);
        this.RESOURCE_ICON_ANIMATION = (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).toString();
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).delete_(0, (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).length());
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(ROOT);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append((FlagGameResources_jclinit(), FlagGameResources_ICON));
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(string);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(this.ICON_SIZE);
        this.RESOURCE_ICON = (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).toString();
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).delete_(0, (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).length());
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(ROOT);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append((FlagGameResources_jclinit(), FlagGameResources_ICON_BUILD));
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(string);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(this.ICON_SIZE);
        this.RESOURCE_ICON_BUILD = (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).toString();
   }
};

JString FlagGameResources_ICON;
JString FlagGameResources_BUILD;
JString FlagGameResources_DESTROY;
JString FlagGameResources_ICON_BUILD;

void FlagGameResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FlagGameResources_ICON = JR_lit("_icon");
   
   FlagGameResources_BUILD = JR_lit("_build");
   
   FlagGameResources_DESTROY = JR_lit("_destroy");
   
   FlagGameResources_ICON_BUILD = JR_concat(JR_ofString(JR_lit("_icon")), JR_ofString((FlagGameResources_jclinit(), FlagGameResources_BUILD)));
}


