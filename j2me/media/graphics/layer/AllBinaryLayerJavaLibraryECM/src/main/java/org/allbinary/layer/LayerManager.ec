// Generated Code Do Not Modify
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "ABSystemWrapper"
import "TsUtil"
import "LayerManagerLoggingBase"
import "BasicArrayListD"
import "BasicArrayList"
import "SynchObject"
import "AllBinaryLayer"
import "Layer"
import "Graphics"

public class LayerManager : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ABSystemWrapper systemWrapper;
   TsUtil tsUtil;
   LayerManagerLoggingBase layerManagerLogging;
   BasicArrayList list;
   SynchObject anyType;

   void jfields_LayerManager()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.systemWrapper = ABSystemWrapper_getInstance();
    this.tsUtil = TsUtil_getInstance();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
    this.anyType = (SynchObject { }).jinit_SynchObject_0();
   }
   LayerManager jinit_LayerManager_1(LayerManagerLoggingBase layerManagerLogging)
   {
      jinit_JObject_0();
      jfields_LayerManager();
      {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.layerManagerLogging = layerManagerLogging;
      }
      return this;
   }
   virtual bool contains(AllBinaryLayer layerInterface)
   {
        return this.list.contains(layerInterface);
   }
   virtual void update(AllBinaryLayer layerInterface)
   {
        bool had;
        had = this.list.remove(layerInterface);
        if (had) {
            AllBinaryLayer nextLayerInterface;
            int size;
            nextLayerInterface = null;
            size = this.list.size();
            { int index; for (index = 0; index < size; index++) {
                nextLayerInterface = ((AllBinaryLayer)(this.list.get_(index)));
                if (layerInterface.getZP() > nextLayerInterface.getZP()) {
                    this.list.addAt(index, layerInterface);
                    return;
                }
            } }
            this.list.add(layerInterface);
        }
   }
   virtual void insert(AllBinaryLayer layerInterface)
   {
        AllBinaryLayer nextLayerInterface;
        int size;
        nextLayerInterface = null;
        size = this.list.size();
        { int index; for (index = 0; index < size; index++) {
            nextLayerInterface = ((AllBinaryLayer)(this.list.get_(index)));
            if (layerInterface.getZP() > nextLayerInterface.getZP()) {
                this.appendAt(layerInterface, index);
                return;
            }
        } }
        this.append(layerInterface);
   }
   virtual void append(AllBinaryLayer layerInterface)
   {
        this.layerManagerLogging.append(layerInterface);
        this.list.add(layerInterface);
   }
   virtual void appendAt(AllBinaryLayer layerInterface, int index)
   {
        this.layerManagerLogging.appendAt(layerInterface, index);
        this.list.addAt(index, layerInterface);
   }
   virtual void remove(AllBinaryLayer layerInterface)
   {
        JR_monitorEnter((JObject)(void *)(this.anyType));
        {
            bool result;
            this.layerManagerLogging.remove(layerInterface);
            result = this.list.remove(layerInterface);
            this.layerManagerLogging.removeResult(this, layerInterface, result);
        }
        JR_monitorExit((JObject)(void *)(this.anyType));
   }
   virtual Layer getLayerAt(int index)
   {
        return ((Layer)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
   }
   virtual int getSize()
   {
        return this.list.size();
   }
   virtual void cleanup()
   {
        JR_monitorEnter((JObject)(void *)(this.anyType));
        {
            this.list.clear();
            this.layerManagerLogging.clear();
            this.tsUtil.gc();
            this.tsUtil.gc();
        }
        JR_monitorExit((JObject)(void *)(this.anyType));
   }
   virtual void paint(Graphics g, int x, int y)
   {
        JR_monitorEnter((JObject)(void *)(this.anyType));
        {
            Layer comp;
            comp = null;
            
            { int index; for (index = this.list.size(); --index >= 0; ) {
                comp = ((Layer)(this.list.objectArray[JR_index((void *)(this.list.objectArray), index)]));
                if (comp != null && comp.isVisible()) {
                    comp.paint(g);
                }
            } }
        }
        JR_monitorExit((JObject)(void *)(this.anyType));
   }
};


void LayerManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


