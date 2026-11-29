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
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "ProgressCanvasFactory"
import "Sounds"
import "SoundsFactoryInterface"
import "TsUtil"
import "NoPlayer"
import "Player"
import "InputStream"
import "StringUtil"

//NotDeviceSpecificNoMediaMIDP1Library
public class AllBinaryMediaManager : JObject
{
public:
   AllBinaryMediaManager jinit_AllBinaryMediaManager_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString AllBinaryMediaManager_THIS;

void AllBinaryMediaManager_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AllBinaryMediaManager_THIS = JR_lit("AllBinaryMediaManagerNoMediaMIDP1");
}

bool AllBinaryMediaManager_isMuted()
{
        return false;
}

void AllBinaryMediaManager_setMuted(bool aMuted)
{
}

bool AllBinaryMediaManager_update()
{
        return true;
}

void AllBinaryMediaManager_init(JObject soundsFactoryInterface)
{
      ProgressCanvas jtemp1;
      Sounds jtemp2;
        LogUtil logUtil;
        CommonStrings commonString;
        logUtil = LogUtil_getInstance();
        commonString = CommonStrings_getInstance();
        logUtil.putF(commonString.START, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), commonString.INIT);
        jtemp1 = ProgressCanvasFactory_getInstance();
        jtemp1.addNormalPortion(50, JR_lit("Media Manager"));
        jtemp2 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
        jtemp2.init();
}

void AllBinaryMediaManager_shutdown(JObject soundsFactoryInterface)
{
      Sounds jtemp3;
      Sounds jtemp4;
      TsUtil jtemp5;
        jtemp3 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
        jtemp3.stopAll();
        jtemp4 = (Sounds { }).jinit_Sounds_1(soundsFactoryInterface);
        jtemp4.closeAll();
        jtemp5 = TsUtil_getInstance();
        jtemp5.gc();
}

JObject AllBinaryMediaManager_createPlayerFromInputStream(InputStream stream, JString type)
{
        LogUtil logUtil;
        CommonStrings commonString;
        logUtil = LogUtil_getInstance();
        commonString = CommonStrings_getInstance();
        logUtil.putF(commonString.START, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), JR_lit("creatPlayer(InputStream)"));
        return ((JObject)((NoPlayer_jclinit(), NoPlayer_NO_PLAYER)));
}

JObject AllBinaryMediaManager_createPlayer(JString locator)
{
        LogUtil logUtil;
        CommonStrings commonString;
        logUtil = LogUtil_getInstance();
        commonString = CommonStrings_getInstance();
        logUtil.putF(commonString.START, (AllBinaryMediaManager_jclinit(), AllBinaryMediaManager_THIS), JR_lit("creatPlayer(locator)"));
        return ((JObject)((NoPlayer_jclinit(), NoPlayer_NO_PLAYER)));
}

// synchronized
void AllBinaryMediaManager_playTone(int frequency, int time, int volume)
{
}

JString * AllBinaryMediaManager_getSupportedContentTypes(JString protocol)
{
      StringUtil jtemp6;
        jtemp6 = StringUtil_getInstance();
        return jtemp6.getArrayInstance();
}

JString * AllBinaryMediaManager_getSupportedProtocols(JString content_type)
{
      StringUtil jtemp7;
        jtemp7 = StringUtil_getInstance();
        return jtemp7.getArrayInstance();
}


