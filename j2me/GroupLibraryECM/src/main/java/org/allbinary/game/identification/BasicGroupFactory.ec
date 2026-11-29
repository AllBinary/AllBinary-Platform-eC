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
// package org.allbinary.game.identification
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "Group"

public class BasicGroupFactory : JObject
{
public:
   JString NAME;
   JString NO_SUCH_GROUP;
   Group GOOD;
   Group ENEMY;
   Group ENEMY_ON_LEVEL;
   Group NONE;
   Group * GOOD_ARRAY;
   Group * ENEMY_ARRAY;
   Group * ENEMY_ON_LEVEL_ARRAY;
   Group * NONE_ARRAY;

   void jfields_BasicGroupFactory()
   {
    this.NAME = JR_lit("GROUP_NAME");
    this.NO_SUCH_GROUP = JR_lit("No Such Group: ");
    this.GOOD = (Group { }).jinit_Group_2(JR_lit("Good Guys"), ((short) 0));
    this.ENEMY = (Group { }).jinit_Group_2(JR_lit("Bad Guys"), ((short) 1));
    this.ENEMY_ON_LEVEL = (Group { }).jinit_Group_2(JR_lit("Bad Guys on Level"), ((short) 2));
    this.NONE = (Group { }).jinit_Group_2(JR_lit("Not On A Team"), ((short) 3));
    this.GOOD_ARRAY = ((Group *) JR_arrayOfRef(1, this.GOOD));
    this.ENEMY_ARRAY = ((Group *) JR_arrayOfRef(1, this.ENEMY));
    this.ENEMY_ON_LEVEL_ARRAY = ((Group *) JR_arrayOfRef(2, this.ENEMY, this.ENEMY_ON_LEVEL));
    this.NONE_ARRAY = ((Group *) JR_arrayOfRef(1, this.NONE));
   }

   BasicGroupFactory jinit_BasicGroupFactory_0()
   {
      jinit_JObject_0();
      jfields_BasicGroupFactory();
      return this;
   }
};

JObject BasicGroupFactory_instance;

void BasicGroupFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   BasicGroupFactory_instance = jtemp1.NULL_OBJECT;
}

BasicGroupFactory BasicGroupFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((BasicGroupFactory_jclinit(), BasicGroupFactory_instance) == jtemp2.NULL_OBJECT) {
            BasicGroupFactory_instance = (BasicGroupFactory { }).jinit_BasicGroupFactory_0();
        }
        return ((BasicGroupFactory)((BasicGroupFactory_jclinit(), BasicGroupFactory_instance)));
}


