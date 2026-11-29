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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LayerManagerLoggingBase"
import "LogUtil"
import "StringMaker"
import "TsUtil"
import "AllBinaryLayer"
import "StringUtil"
import "LayerManager"
import "CommonSeps"

public class LayerManagerLogging : LayerManagerLoggingBase
{
public:
   LogUtil logUtil;
   StringMaker stringBuilder;
   JString APPEND;
   JString APPEND_;
   JString _AT__;
   JString ATTEMPT_REMOVE_;
   JString REMOVE_;
   JString REMOVE;
   JString DID_NOT_REMOVE;
   JString CLEAR;

   void jfields_LayerManagerLogging()
   {
    this.logUtil = LogUtil_getInstance();
    this.stringBuilder = (StringMaker { }).jinit_StringMaker_0();
    this.APPEND = JR_lit("append");
    this.APPEND_ = JR_lit(" append: ");
    this._AT__ = JR_lit(" at: ");
    this.ATTEMPT_REMOVE_ = JR_lit(" Remove Attempt: ");
    this.REMOVE_ = JR_lit(" Remove: ");
    this.REMOVE = JR_lit("remove");
    this.DID_NOT_REMOVE = JR_lit(" Did not remove: ");
    this.CLEAR = JR_lit(" Clear List");
   }

   LayerManagerLogging jinit_LayerManagerLogging_0()
   {
      jinit_LayerManagerLoggingBase_0();
      jfields_LayerManagerLogging();
      return this;
   }
   virtual void append(AllBinaryLayer layerInterface)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      TsUtil jtemp4;
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        jtemp4 = TsUtil_getInstance();
        jtemp3 = this.stringBuilder.appendint(jtemp4.hashCode1(this));
        jtemp2 = jtemp3.append(this.APPEND_);
        jtemp1 = jtemp2.append(layerInterface.getName());
        this.logUtil.putF(jtemp1.toString(), this, this.APPEND);
   }
   virtual void appendAt(AllBinaryLayer layerInterface, int index)
   {
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      TsUtil jtemp10;
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        jtemp10 = TsUtil_getInstance();
        jtemp9 = this.stringBuilder.appendint(jtemp10.hashCode1(this));
        jtemp8 = jtemp9.append(this.APPEND_);
        jtemp7 = jtemp8.append(layerInterface.getName());
        jtemp6 = jtemp7.append(this._AT__);
        jtemp5 = jtemp6.appendint(index);
        this.logUtil.putF(jtemp5.toString(), this, this.APPEND);
   }
   virtual void remove(AllBinaryLayer layerInterface)
   {
      StringMaker jtemp11;
      StringMaker jtemp12;
      StringMaker jtemp13;
      TsUtil jtemp14;
      StringMaker jtemp15;
      StringMaker jtemp16;
      StringMaker jtemp17;
      TsUtil jtemp18;
      StringUtil jtemp19;
        if (layerInterface == null) {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            jtemp18 = TsUtil_getInstance();
            jtemp19 = StringUtil_getInstance();
            jtemp17 = this.stringBuilder.appendint(jtemp18.hashCode1(this));
            jtemp16 = jtemp17.append(this.ATTEMPT_REMOVE_);
            jtemp15 = jtemp16.append(jtemp19.toString1(layerInterface));
            this.logUtil.putF(jtemp15.toString(), this, this.REMOVE);
        } else {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            jtemp14 = TsUtil_getInstance();
            jtemp13 = this.stringBuilder.appendint(jtemp14.hashCode1(this));
            jtemp12 = jtemp13.append(this.ATTEMPT_REMOVE_);
            jtemp11 = jtemp12.append(layerInterface.getName());
            this.logUtil.putF(jtemp11.toString(), this, this.REMOVE);
        }
   }
   virtual void removeResult(LayerManager layerManager, AllBinaryLayer layerInterface, bool result)
   {
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      TsUtil jtemp23;
      StringMaker jtemp24;
      StringMaker jtemp25;
      StringMaker jtemp26;
      TsUtil jtemp27;
      StringMaker jtemp28;
      StringMaker jtemp29;
      StringMaker jtemp30;
      TsUtil jtemp31;
      StringUtil jtemp32;
        if (layerInterface == null) {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            jtemp31 = TsUtil_getInstance();
            jtemp32 = StringUtil_getInstance();
            jtemp30 = this.stringBuilder.appendint(jtemp31.hashCode1(this));
            jtemp29 = jtemp30.append(this.REMOVE_);
            jtemp28 = jtemp29.append(jtemp32.toString1(layerInterface));
            this.logUtil.putF(jtemp28.toString(), this, this.REMOVE);
        } else if (result) {
            if (LayerManagerLogging_removeFailed) {
                this.stringBuilder.delete_(0, this.stringBuilder.length());
                jtemp27 = TsUtil_getInstance();
                jtemp26 = this.stringBuilder.appendint(jtemp27.hashCode1(this));
                jtemp25 = jtemp26.append(this.REMOVE_);
                jtemp24 = jtemp25.append(layerInterface.getName());
                this.logUtil.putF(jtemp24.toString(), this, this.REMOVE);
            }
        } else {
            this.stringBuilder.delete_(0, this.stringBuilder.length());
            jtemp23 = TsUtil_getInstance();
            jtemp22 = this.stringBuilder.appendint(jtemp23.hashCode1(this));
            jtemp21 = jtemp22.append(this.DID_NOT_REMOVE);
            jtemp20 = jtemp21.append(layerInterface.getName());
            this.logUtil.putF(jtemp20.toString(), this, this.REMOVE);
            LayerManagerLogging_removeFailed = true;
        }
   }
   void log(LayerManager layerManager)
   {
      StringMaker jtemp33;
      TsUtil jtemp34;
      StringMaker jtemp35;
      StringMaker jtemp36;
        int size;
        CommonSeps commonSeps;
        AllBinaryLayer allBinaryLayer;
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        size = layerManager.getSize();
        commonSeps = CommonSeps_getInstance();
        jtemp34 = TsUtil_getInstance();
        jtemp33 = this.stringBuilder.append(Integer_toHexString(jtemp34.hashCode1(layerManager)));
        jtemp33.append(commonSeps.COLON_SEP);
        jtemp35 = this.stringBuilder.appendint(size);
        jtemp35.append(commonSeps.COLON_SEP);
        allBinaryLayer = null;
        { int index; for (index = 0; index < size; index++) {
            allBinaryLayer = (((AllBinaryLayer)(layerManager.getLayerAt(index))));
            jtemp36 = this.stringBuilder.append(allBinaryLayer.getName());
            jtemp36.append(commonSeps.COMMA);
        } }
        this.logUtil.putF(this.stringBuilder.toString(), this, this.REMOVE);
   }
   virtual void clear()
   {
      StringMaker jtemp37;
      StringMaker jtemp38;
      TsUtil jtemp39;
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        jtemp39 = TsUtil_getInstance();
        jtemp38 = this.stringBuilder.appendint(jtemp39.hashCode1(this));
        jtemp37 = jtemp38.append(this.CLEAR);
        this.logUtil.putF(jtemp37.toString(), this, this.CLEAR);
   }
};

LayerManagerLogging LayerManagerLogging_instance;
bool LayerManagerLogging_removeFailed = false;

void LayerManagerLogging_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LayerManagerLogging_instance = (LayerManagerLogging { }).jinit_LayerManagerLogging_0();
}

LayerManagerLogging LayerManagerLogging_getInstance()
{
        return (LayerManagerLogging_jclinit(), LayerManagerLogging_instance);
}


