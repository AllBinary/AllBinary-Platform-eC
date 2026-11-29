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
// package org.allbinary.game.layer.identification
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerManagerEventListener"
import "LogUtil"
import "BasicArrayListD"
import "BasicArrayList"
import "LayerManagerEventHandler"
import "Group"
import "GroupInterfaceCompositeInterface"
import "StringMaker"
import "ForcedLogUtil"
import "EventStrings"
import "AllBinaryEventObject"
import "AllBinaryLayer"
import "LayerManagerEvent"
import "CommonSeps"
import "CommonLabels"

public class GroupLayerManagerListener : LayerManagerEventListener
{
public:
   LogUtil logUtil;
   BasicArrayList list;

   void jfields_GroupLayerManagerListener()
   {
    this.logUtil = LogUtil_getInstance();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   GroupLayerManagerListener jinit_GroupLayerManagerListener_0()
   {
      LayerManagerEventHandler jtemp1;
      jinit_LayerManagerEventListener_0();
      jfields_GroupLayerManagerListener();
      {
        jtemp1 = LayerManagerEventHandler_getInstance();
        jtemp1.addListener(this);
      }
      return this;
   }
   virtual void clear()
   {
        BasicArrayList groupList;
        int size;
        groupList = null;
        size = this.list.size();
        { int index; for (index = size - 1; index >= 0; index--) {
            groupList = ((BasicArrayList)(this.list.objectArray[index]));
            groupList.clear();
        } }
   }
   virtual int getGroupSizeFromInterface(JObject groupInterfaceCompositeInterface)
   {
        Group * groupInterfaceArray;
        groupInterfaceArray = ((Group *)((void * (*)(void *))JR_method(groupInterfaceCompositeInterface, "getGroupInterface"))(groupInterfaceCompositeInterface));
        return this.getGroupSize(groupInterfaceArray[0]);
   }
   virtual int getGroupSize(Group groupInterface)
   {
        int id;
        id = ((int) groupInterface.getGroupId());
        return this.getGroupSizeById(id);
   }
   virtual BasicArrayList getList(Group groupInterface)
   {
        int id;
        id = ((int) groupInterface.getGroupId());
        return this.getListById(id);
   }
   BasicArrayList getListById(int groupId)
   {
        BasicArrayList groupList;
        groupList = ((BasicArrayList)(this.list.objectArray[groupId]));
        return groupList;
   }
   int getGroupSizeById(int groupId)
   {
        BasicArrayList groupList;
        int size;
        groupList = ((BasicArrayList)(this.list.objectArray[groupId]));
        size = groupList.size();
        return size;
   }
   virtual bool areAllOtherGroupsEmpty(Group groupInterface)
   {
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        int id;
        int size;
        id = ((int) groupInterface.getGroupId());
        size = this.list.size();
        { int index; for (index = size - 1; index >= 0; index--) {
            if (id != index) {
                int groupSize;
                groupSize = this.getGroupSizeById(index);
                if (groupSize != 0) {
                    jtemp4 = (StringMaker { }).jinit_StringMaker_0();
                    jtemp3 = jtemp4.append(JR_lit("Group Size: "));
                    jtemp2 = jtemp3.appendint(groupSize);
                    this.logUtil.putF(jtemp2.toString(), this, JR_lit("areAllOtherGroupsEmpty"));
                    return false;
                }
            }
        } }
        return true;
   }
   bool isIdInList(int id, BasicArrayList excludeGroupList)
   {
        int size;
        Group * groupInterfaceArray;
        Group groupInterface;
        int groupId;
        size = excludeGroupList.size();
        groupInterfaceArray = null;
        groupInterface = null;
        groupId = 0;
        { int index; for (index = size - 1; index >= 0; index--) {
            int size2;
            groupInterfaceArray = ((Group *)(excludeGroupList.objectArray[index]));
            size2 = JR_len(groupInterfaceArray);
            { int index2; for (index2 = 0; index2 < size2; index2++) {
                groupInterface = groupInterfaceArray[index2];
                groupId = ((int) groupInterface.getGroupId());
                if (groupId == id) {
                    return true;
                }
            } }
        } }
        return false;
   }
   virtual bool areAllOtherGroupsLessThan(BasicArrayList excludeGroupList, int maxSize)
   {
        int size;
        size = this.list.size();
        { int index; for (index = size - 1; index >= 0; index--) {
            if (!this.isIdInList(index, excludeGroupList)) {
                int groupSize;
                groupSize = this.getGroupSizeById(index);
                if (groupSize >= maxSize) {
                    return false;
                }
            }
        } }
        return true;
   }
   virtual void init(int total)
   {
        while (this.list.size() <= total + 1) {
            this.list.add((BasicArrayListD { }).jinit_BasicArrayListD_0());
        }
   }
   virtual void onEvent(AllBinaryEventObject eventObject)
   {
      EventStrings jtemp5;
        jtemp5 = EventStrings_getInstance();
        ForcedLogUtil_log(jtemp5.PERFORMANCE_MESSAGE, this);
   }
   virtual void onCreateLayerManagerEvent(LayerManagerEvent layerManagerEvent)
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
        AllBinaryLayer layerInterface;
        Group * groupInterfaceArray;
        int size;
        int id;
        BasicArrayList groupList;
        layerInterface = layerManagerEvent.getLayerInterface();
        groupInterfaceArray = layerInterface.getGroupInterface();
        size = JR_len(groupInterfaceArray);
        id = 0;
        groupList = null;
        { int index; for (index = 0; index < size; index++) {
            id = ((int) groupInterfaceArray[index].getGroupId());
            groupList = ((BasicArrayList)(this.list.objectArray[id]));
            if (groupList == null) {
                jtemp8 = (StringMaker { }).jinit_StringMaker_0();
                jtemp7 = jtemp8.append(JR_lit("id: "));
                jtemp6 = jtemp7.appendint(id);
                this.logUtil.putF(jtemp6.toString(), this, JR_lit("onCreateLayerManagerEvent"));
            }
            if (!groupList.contains(layerInterface)) {
                groupList.add(layerInterface);
            } else {
            }
        } }
   }
   virtual void onDeleteLayerManagerEvent(LayerManagerEvent layerManagerEvent)
   {
        AllBinaryLayer layerInterface;
        Group * groupInterfaceArray;
        int size;
        int id;
        BasicArrayList groupList;
        layerInterface = layerManagerEvent.getLayerInterface();
        groupInterfaceArray = layerInterface.getGroupInterface();
        size = JR_len(groupInterfaceArray);
        id = 0;
        groupList = null;
        { int index; for (index = 0; index < size; index++) {
            id = ((int) groupInterfaceArray[index].getGroupId());
            groupList = ((BasicArrayList)(this.list.objectArray[id]));
            groupList.remove(layerInterface);
        } }
   }
   virtual void log()
   {
      CommonSeps jtemp9;
      CommonLabels jtemp10;
        StringMaker stringBuffer;
        JString GROUP;
        JString SPACE;
        JString TOTAL_LABEL;
        int size;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        GROUP = JR_lit("Group: ");
        jtemp9 = CommonSeps_getInstance();
        SPACE = jtemp9.SPACE;
        jtemp10 = CommonLabels_getInstance();
        TOTAL_LABEL = jtemp10.TOTAL_LABEL;
        size = this.list.size();
        { int index; for (index = size - 1; index >= 0; index--) {
            BasicArrayList groupList;
            groupList = ((BasicArrayList)(this.list.objectArray[index]));
            stringBuffer.append(GROUP);
            stringBuffer.appendint(index);
            stringBuffer.append(SPACE);
            stringBuffer.append(TOTAL_LABEL);
            stringBuffer.appendint(groupList.size());
            stringBuffer.append(SPACE);
        } }
        this.logUtil.putF(stringBuffer.toString(), this, JR_lit("log"));
   }
};

GroupLayerManagerListener GroupLayerManagerListener_SINGLETON;

void GroupLayerManagerListener_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GroupLayerManagerListener_SINGLETON = (GroupLayerManagerListener { }).jinit_GroupLayerManagerListener_0();
}

GroupLayerManagerListener GroupLayerManagerListener_getInstance()
{
        return (GroupLayerManagerListener_jclinit(), GroupLayerManagerListener_SINGLETON);
}


