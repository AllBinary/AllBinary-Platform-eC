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
// package org.allbinary.image.gui
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "ImageProcessorInputCompositeInterface"
import "LogUtil"
import "CommonStrings"
import "ImageStrings"
import "ImageProcessorInput"
import "BufferedImage"
import "MirrorImageUtil"
import "File"
import "ImageIO"
import "RenderedImage"
import "JLayeredPane"
import "ButtonGroup"
import "Graphics"
import "JCheckBox"
import "JButton"
import "JRadioButton"
import "JLabel"
import "ActionListener"
import "ActionEvent"

public class MirrorImageJPanel : JPanel
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   ImageStrings imageStrings;
   ImageProcessorInput imageProcessorInput;
   BufferedImage result;
   ButtonGroup buttonGroup;
   JButton generateJButton;
   JCheckBox horizontalJCheckBox;
   JLabel jLabel2;
   JLayeredPane jLayeredPane1;
   JPanel jPanel1;
   JPanel jPanel2;
   JPanel jPanel3;
   JRadioButton renameJRadioButton;
   JCheckBox verticleJCheckBox;
   JRadioButton writeOverOriginalJRadioButton;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ImageProcessorInputCompositeInterface") || JPanel::jimplements(jname);
   }

   void jfields_MirrorImageJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.imageStrings = ImageStrings_getInstance();
   }
   MirrorImageJPanel jinit_MirrorImageJPanel_1(ImageProcessorInput imageProcessorInput)
   {
      {
        jinit_JPanel_0();
        jfields_MirrorImageJPanel();
        this.logUtil.putF(JR_lit("Starting"), this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
      }
      return this;
   }
   virtual void process()
   {
      Thread jtemp1;
        jtemp1 = null /* Java anonymous class of Thread: not converted */;
        jtemp1.start();
   }
   void initComponents()
   {
        GroupLayout jPanel1Layout;
        GroupLayout jPanel2Layout;
        GroupLayout jPanel3Layout;
        GroupLayout layout;
        this.jLayeredPane1 = (JLayeredPane { }).jinit_JLayeredPane_0();
        this.buttonGroup = (ButtonGroup { }).jinit_ButtonGroup_0();
        this.jPanel1 = null /* Java anonymous class of JPanel: not converted */;
        this.jPanel2 = (JPanel { }).jinit_JPanel_0();
        this.horizontalJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.verticleJCheckBox = (JCheckBox { }).jinit_JCheckBox_0();
        this.generateJButton = (JButton { }).jinit_JButton_0();
        this.renameJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.writeOverOriginalJRadioButton = (JRadioButton { }).jinit_JRadioButton_0();
        this.jPanel3 = (JPanel { }).jinit_JPanel_0();
        this.jLabel2 = (JLabel { }).jinit_JLabel_0();
        jPanel1Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(0, 522, (Short_jclinit(), Short_MAX_VALUE)));
        
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(0, 230, (Short_jclinit(), Short_MAX_VALUE)));
        this.horizontalJCheckBox.setSelected(true);
        this.horizontalJCheckBox.setText(JR_lit("Horizontal"));
        this.horizontalJCheckBox.setEnabled(false);
        this.verticleJCheckBox.setText(JR_lit("Verticle"));
        this.verticleJCheckBox.setEnabled(false);
        this.generateJButton.setText(JR_lit("Generate"));
        this.generateJButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.renameJRadioButton.setText(JR_lit("Save As filename_mirror"));
        this.renameJRadioButton.addActionListener(null /* Java anonymous class of ActionListener: not converted */);
        this.writeOverOriginalJRadioButton.setText(JR_lit("Write Over Original"));
        jPanel2Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        
        
        
        
        
        
        
        
        
        
        
        
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().addContainerGap(org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).add(this.verticleJCheckBox).addPreferredGap(org_jdesktop.layout.LayoutStyle.UNRELATED).add(this.horizontalJCheckBox).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.writeOverOriginalJRadioButton).addPreferredGap(org_jdesktop.layout.LayoutStyle.UNRELATED).add(this.renameJRadioButton).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.generateJButton).add(37, 37, 37)));
        
        
        
        
        
        
        
        
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(jPanel2Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.BASELINE).add(this.horizontalJCheckBox).add(this.verticleJCheckBox).add(this.writeOverOriginalJRadioButton).add(this.renameJRadioButton).add(this.generateJButton)).addContainerGap()));
        this.jLabel2.setText(JR_lit("Results:"));
        jPanel3Layout = (GroupLayout { }).jinit_GroupLayout_1(this.jPanel3);
        this.jPanel3.setLayout(jPanel3Layout);
        
        
        
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(this.jLabel2).addContainerGap(433, (Short_jclinit(), Short_MAX_VALUE))));
        
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(this.jLabel2));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(org_jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap().add(this.jPanel3, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addContainerGap()).add(this.jPanel1, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).add(layout.createSequentialGroup().add(this.jPanel2, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE)).addContainerGap(org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(org_jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().add(this.jPanel2, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel3, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org_jdesktop.layout.LayoutStyle.RELATED).add(this.jPanel1, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, org_jdesktop.layout.GroupLayout.DEFAULT_SIZE, (Short_jclinit(), Short_MAX_VALUE))));
   }
   void generateJButtonActionPerformed(ActionEvent evt)
   {
        this.process();
   }
   void renameJRadioButtonActionPerformed(ActionEvent evt)
   {
   }
   virtual ImageProcessorInput getImageProcessorInput()
   {
        return this.imageProcessorInput;
   }
   virtual void setImageProcessorInput(ImageProcessorInput imageProcessorInput)
   {
        this.imageProcessorInput = imageProcessorInput;
   }
};


void MirrorImageJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


