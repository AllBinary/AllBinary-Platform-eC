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
// package org.allbinary.input.automation.module.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "JLabel"
import "GroupLayout"

public class BlankModuleConfigurationJPanel : JPanel
{
public:
   JLabel jLabel1;
   BlankModuleConfigurationJPanel jinit_BlankModuleConfigurationJPanel_0()
   {
      jinit_JPanel_0();
      {
        this.initComponents();
      }
      return this;
   }
   void initComponents()
   {
        GroupLayout layout;
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.jLabel1.setText(JR_lit("No Configuration Available"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(GroupLayout_Alignment.TRAILING, layout.createSequentialGroup().addContainerGap(231, (Short_jclinit(), Short_MAX_VALUE)).addComponent(this.jLabel1).addGap(225, 225, 225)));
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.jLabel1).addContainerGap(362, (Short_jclinit(), Short_MAX_VALUE))));
   }
};


void BlankModuleConfigurationJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


