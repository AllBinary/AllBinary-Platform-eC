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
// package org.allbinary.game.ag.layer.weapon.mine
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicGameResources"
import "NullUtil"

public class MineWeaponResources : BasicGameResources
{
public:
   JString DROP_TEXT_RESOURCE;
   JString DROP_RESOURCE;
   JString DROP_ICON_RESOURCE;

   void jfields_MineWeaponResources()
   {
    this.DROP_TEXT_RESOURCE = JR_lit("/mine_drop_text_20_by_20.png");
    this.DROP_RESOURCE = JR_lit("/mine_drop_20_by_20.png");
    this.DROP_ICON_RESOURCE = JR_lit("/mine_drop_icon_20_by_20.png");
   }
   MineWeaponResources jinit_MineWeaponResources_0()
   {
      jinit_BasicGameResources_0();
      jfields_MineWeaponResources();
      {
        JString ROOT;
        JString SMALL;
        JString MEDIUM;
        JString SIZE_FOUR;
        JString SIZE_FIVE;
        JString SIZE_SIX;
        JString * SIZE;
        ROOT = JR_lit("/mine");
        SMALL = JR_lit("_20_by_20.png");
        MEDIUM = SMALL;
        SIZE_FOUR = SMALL;
        SIZE_FIVE = SMALL;
        SIZE_SIX = SMALL;
        SIZE = ((JString *) JR_arrayOfRef(5, SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX));
        BasicGameResources::init(ROOT, (void *)(SIZE));
      }
      return this;
   }
};

JObject MineWeaponResources_instance;

void MineWeaponResources_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   MineWeaponResources_instance = jtemp1.NULL_OBJECT;
}

MineWeaponResources MineWeaponResources_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((MineWeaponResources_jclinit(), MineWeaponResources_instance) == jtemp2.NULL_OBJECT) {
            MineWeaponResources_instance = (MineWeaponResources { }).jinit_MineWeaponResources_0();
        }
        return ((MineWeaponResources)((MineWeaponResources_jclinit(), MineWeaponResources_instance)));
}


