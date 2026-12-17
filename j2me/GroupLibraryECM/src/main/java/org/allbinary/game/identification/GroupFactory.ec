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
import "LogUtil"
import "Group"
import "BasicArrayListD"
import "BasicArrayList"
import "StringMaker"
import "StringUtil"

public class GroupFactory : JObject
{
public:
   LogUtil logUtil;
   Group * NULL_GROUP_ARRAY;
   BasicArrayList list;
   int index;

   void jfields_GroupFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.NULL_GROUP_ARRAY = ((Group *) JR_newArray(sizeof(Group), 0));
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.index = 0;
   }

   GroupFactory jinit_GroupFactory_0()
   {
      jinit_JObject_0();
      jfields_GroupFactory();
      return this;
   }
   virtual Group getNextGroup()
   {
        Group group;
        group = ((Group)(this.list.objectArray[JR_index((void *)(this.list.objectArray), this.index)]));
        this.index++;
        return group;
   }
   virtual Group getNextGroupByName(JString name)
   {
        Group group;
        group = this.getNextGroup();
        group.setName(name);
        return group;
   }
   virtual void init(short groups, JString * nameArray)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
        StringMaker stringMaker;
        StringUtil stringUtil;
        JString TEAM;
        int size;
        JString name;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        stringUtil = StringUtil_getInstance();
        TEAM = JR_lit("Team ");
        this.list.clear();
        this.index = 0;
        size = this.list.size();
        name = null;
        while (size < ((int) groups)) {
            name = stringUtil.EMPTY_STRING;
            if (size < JR_len(nameArray)) {
                name = nameArray[JR_index((void *)(nameArray), size)];
            } else {
                stringMaker.delete_(0, stringMaker.length());
                jtemp2 = stringMaker.append(TEAM);
                jtemp1 = jtemp2.appendint(size);
                name = jtemp1.toString();
            }
            this.list.add((Group { }).jinit_Group_2(name, ((short) (size + 3))));
            size++;
        }
   }
};

GroupFactory GroupFactory_instance;

void GroupFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GroupFactory_instance = (GroupFactory { }).jinit_GroupFactory_0();
}

GroupFactory GroupFactory_getInstance()
{
        return (GroupFactory_jclinit(), GroupFactory_instance);
}


