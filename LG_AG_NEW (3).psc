PSCAD 4.2.1

Settings
 {
 Id = "1773223388.1785987289"
 Author = "KIIT0001.KIIT0001"
 Desc = ""
 Arch = "windows"
 Options = 32
 Build = 18
 Warn = 1
 Check = 15
 Libs = ""
 Source = ""
 RunInfo = 
  {
  Fin = 5
  Step = 5e-005
  Plot = 0.00025
  Chat = 0.001
  Brch = 0.0005
  Lat = 100
  Options = 0
  Advanced = 4607
  Debug = 0
  StartFile = ""
  OFile = "LG_AG.out"
  SFile = "noname.snp"
  SnapTime = 0.3
  Mruns = 10
  Mrunfile = 0
  StartType = 1
  PlotType = 0
  SnapType = 0
  MrunType = "mrun"
  }

 }

Definitions
 {
 Module("Main")
  {
  Desc = ""
  FileDate = 0
  Nodes = 
   {
   }

  Graphics = 
   {
   Rectangle(-18,-18,18,18)
   }


  Page(E_JUMBO,Landscape,16,[768,386],5)
   {
   0.source_3([414,1116],3,0,-1)
    {
    Name = "Source 1"
    Type = "5"
    Grnd = "1"
    View = "1"
    Spec = "0"
    VCtrl = "0"
    FCtrl = "0"
    Vm = "69.0 [kV]"
    Tc = "0.05 [sec]"
    f = "50.0 [Hz]"
    Ph = "10.0 [°]"
    Vbase = "230.0 [kV]"
    Sbase = "100.0 [MVA]"
    Vpu = "1.0 [pu]"
    PhT = "0.0 [deg]"
    Pinit = "0.0 [pu]"
    Qinit = "0.0 [pu]"
    R = "1.0 [ohm]"
    Rs = "1.0 [ohm]"
    Rp = "1.0 [ohm]"
    Lp = "0.1 [H]"
    R' = "0.06 [ohm]"
    L = "0.0063375 [H]"
    C = "0.0 [uF]"
    L' = "0.1 [H]"
    C' = "0.0001 [uF]"
    IA = ""
    IB = ""
    IC = ""
    }
   0.breaker3([576,1008],4,0,150)
    {
    Ctrl = "0"
    OPCUR = "0"
    ENAB = "0"
    CLVL = "0.0"
    View = "1"
    ViewB = "1"
    DisPQ = "1"
    NAME = "BRK1n"
    NAMEA = "BRKA"
    NAMEB = "BRKB"
    NAMEC = "BRKC"
    ROFF = "1.0e6 [ohm]"
    RON = "0.1 [ohm]"
    PRER = "0.5 [ohm]"
    TDA = "0.0 [s]"
    TDB = "0.0 [s]"
    TDC = "0.0 [s]"
    TDRA = "0.05 [s]"
    TDRB = "0.05 [s]"
    TDRC = "0.05 [s]"
    PostIns = "0"
    TDBOA = "0.005"
    IBRA = ""
    IBRB = ""
    IBRC = ""
    IBR0 = ""
    SBRA = ""
    SBRB = ""
    SBRC = ""
    BP = ""
    BQ = ""
    BOpen1 = "0"
    BOpen2 = "0"
    BOpen3 = "0"
    P = "0"
    Q = "0"
    }
   -Wire-([414,1080],0,0,-1)
    {
    Vertex="0,0;0,-72"
    }
   -Bus-([666,972],0,0,-1)
    {
    P1 = [0,0]
    P2 = [0,306]
    I = 1
    NAME = BUS1
    BASKV = 25[kv]
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   -Wire-([612,1008],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   0.xfmr-3p2w([504,1008],0,0,-1)
    {
    Name = "T1"
    Tmva = "20.0 [MVA]"
    f = "50.0 [Hz]"
    YD1 = "1"
    YD2 = "0"
    Lead = "1"
    Xl = "0.103 [p.u.]"
    Ideal = "1"
    NLL = "0.0 [p.u.]"
    CuL = "0.000177 [p.u.]"
    Tap = "0"
    View = "1"
    Dtls = "1"
    V1 = "69.0 [kV]"
    V2 = "25.0 [kV]"
    Enab = "1"
    Sat = "1"
    Xair = "0.1 [p.u.]"
    Tdc = "1.0 [sec]"
    Xknee = "1.25 [p.u.]"
    Txk = "0.1 [sec]"
    Im1 = "1 [%]"
    ILA1 = ""
    ILB1 = ""
    ILC1 = ""
    IAB1 = ""
    IBC1 = ""
    ICA1 = ""
    ILA2 = ""
    ILB2 = ""
    ILC2 = ""
    IAB2 = ""
    IBC2 = ""
    ICA2 = ""
    IMA = ""
    IMB = ""
    IMC = ""
    FLXA = ""
    FLXB = ""
    FLXC = ""
    IMAB = ""
    IMBC = ""
    IMCA = ""
    FLXAB = ""
    FLXBC = ""
    FLXCA = ""
    }
   -Wire-([414,1008],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.ammeter([666,1098],0,0,210)
    {
    Name = "i1"
    }
   -Bus-([972,882],0,0,-1)
    {
    P1 = [0,0]
    P2 = [0,252]
    I = 1
    NAME = BUS 2
    BASKV = 25[kv]
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   0.voltmetergnd([666,1278],0,0,350)
    {
    Name = "E1"
    }
   0.voltmetergnd([972,1134],0,0,250)
    {
    Name = "E2"
    }
   0.ground([504,1044],1,0,-1)
    {
    }
   0.tbreakn([486,900],0,0,100)
    {
    NUMS = "1"
    INIT = "0"
    TO1 = "11.0[s]"
    TO2 = "1.05 [s]"
    }
   0.datalabel([432,900],0,0,-1)
    {
    Name = "BRK1n"
    }
   -Wire-([432,900],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   -Bus-([972,1206],0,0,-1)
    {
    P1 = [0,0]
    P2 = [0,198]
    I = 1
    NAME = BUS 5
    BASKV = 25 [kV]
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   -TLine-([702,1224],0,0,-1)
    {
    Name = "LINE_6"
    Date = 1785844090
    Freq = "50.0 [Hz]"
    Length = "20.0 [km]"
    Dim = 3
    Mode = 1
    Vertex="0,0;0,0;270,0;270,0"
    PageLayer(A/A4,Landscape,50,[768,386],5)
     {
     0.Line_ManualYZ([288,450],0,0,-1)
      {
      NCond = "3"
      PU = "1"
      Estim = "0"
      REst = "10.458"
      ZEst = "1.932"
      TEst = "1.392"
      LONGLN = "0"
      VR = "230 [kV]"
      MVA = "100 [MVA]"
      RPUP = ".6861e-7 [pu/m]"
      XLPUP = ".951e-6 [pu/m]"
      XCPUP = ".571e6 [pu*m]"
      RPUZ = ".7175e-6 [pu/m]"
      XLPUZ = ".251e-5 [pu/m]"
      XCPUZ = ".793e6 [pu*m]"
      RPUZM = "1.0e-6 [pu/m]"
      XLPUZM = ".1e-5 [pu/m]"
      XCPUZM = ".756e6 [pu*m]"
      RP = "0.3e-3 [ohm/m]"
      XLP = "0.25e-3[ohm/m]"
      XCP = "280.1 [Mohm*m]"
      RZ = "0.75e-3 [ohm/m]"
      XLZ = "1.1740e-3 [ohm/m]"
      XCZ = "461.2546 [Mohm*m]"
      RZM = ".295e-3 [ohm/m]"
      XLZM = ".10e-2 [ohm/m]"
      XCZM = "400.0 [Mohm*m]"
      RTP = ".36294e-4 [ohm/m]"
      TTP = "3.425049e-9 [s/m]"
      ZTP = "390.1416 [ohm]"
      RTZ = ".37958e-3 [ohm/m]"
      TTZ = "4.767013e-9 [s/m]"
      ZTZ = "753.5955 [ohm]"
      RTZM = ".3e-4 [ohm/m]"
      TTZM = "4.0e-9 [s/m]"
      ZTZM = "600 [ohm]"
      VR2 = "230 [kV]"
      MVA2 = "100 [MVA]"
      RPUP2 = ".6861e-7 [pu/m]"
      XLPUP2 = ".951e-6 [pu/m]"
      BPUP2 = "1.75131e-6 [pu/m]"
      RPUZ2 = ".7175e-6 [pu/m]"
      XLPUZ2 = ".251e-5 [pu/m]"
      BPUZ2 = "1.26103e-6 [pu/m]"
      RPUZM2 = "1.0e-6 [pu/m]"
      XLPUZM2 = ".1e-5 [pu/m]"
      BPUZM2 = "1.32275e-6 [pu/m]"
      fname = "inputYZ.txt"
      path = "0"
      dformat = "0"
      }
     0.Line_Berg_Options([612,198],0,0,-1)
      {
      BDamp = "0"
      Interp1 = "1"
      F1 = "2000 [Hz]"
      TZ = "0.005 [ms]"
      TP = "0.005 [ms]"
      Inflen = "0"
      }
     }
    }
   0.ammeter([666,1224],0,0,280)
    {
    Name = "i2"
    }
   0.voltmetergnd([972,1404],0,0,420)
    {
    Name = "E5"
    }
   -Bus-([1188,882],0,0,-1)
    {
    P1 = [0,0]
    P2 = [0,108]
    I = 1
    NAME = BUS 3
    BASKV = 25[kv]
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   -TLine-([1224,918],0,0,-1)
    {
    Name = "LINE_2"
    Date = 1785844090
    Freq = "50.0 [Hz]"
    Length = "20.0 [km]"
    Dim = 3
    Mode = 1
    Vertex="0,0;0,0;234,0;234,0"
    PageLayer(A/A4,Landscape,50,[768,386],5)
     {
     0.Line_ManualYZ([288,450],0,0,-1)
      {
      NCond = "3"
      PU = "1"
      Estim = "0"
      REst = "10.458"
      ZEst = "1.932"
      TEst = "1.392"
      LONGLN = "0"
      VR = "230 [kV]"
      MVA = "100 [MVA]"
      RPUP = ".6861e-7 [pu/m]"
      XLPUP = ".951e-6 [pu/m]"
      XCPUP = ".571e6 [pu*m]"
      RPUZ = ".7175e-6 [pu/m]"
      XLPUZ = ".251e-5 [pu/m]"
      XCPUZ = ".793e6 [pu*m]"
      RPUZM = "1.0e-6 [pu/m]"
      XLPUZM = ".1e-5 [pu/m]"
      XCPUZM = ".756e6 [pu*m]"
      RP = "0.3e-3 [ohm/m]"
      XLP = "0.25e-3[ohm/m]"
      XCP = "280.1 [Mohm*m]"
      RZ = "0.75e-3 [ohm/m]"
      XLZ = "1.1740e-3 [ohm/m]"
      XCZ = "461.2546 [Mohm*m]"
      RZM = ".295e-3 [ohm/m]"
      XLZM = ".10e-2 [ohm/m]"
      XCZM = "400.0 [Mohm*m]"
      RTP = ".36294e-4 [ohm/m]"
      TTP = "3.425049e-9 [s/m]"
      ZTP = "390.1416 [ohm]"
      RTZ = ".37958e-3 [ohm/m]"
      TTZ = "4.767013e-9 [s/m]"
      ZTZ = "753.5955 [ohm]"
      RTZM = ".3e-4 [ohm/m]"
      TTZM = "4.0e-9 [s/m]"
      ZTZM = "600 [ohm]"
      VR2 = "230 [kV]"
      MVA2 = "100 [MVA]"
      RPUP2 = ".6861e-7 [pu/m]"
      XLPUP2 = ".951e-6 [pu/m]"
      BPUP2 = "1.75131e-6 [pu/m]"
      RPUZ2 = ".7175e-6 [pu/m]"
      XLPUZ2 = ".251e-5 [pu/m]"
      BPUZ2 = "1.26103e-6 [pu/m]"
      RPUZM2 = "1.0e-6 [pu/m]"
      XLPUZM2 = ".1e-5 [pu/m]"
      BPUZM2 = "1.32275e-6 [pu/m]"
      fname = "inputYZ.txt"
      path = "0"
      dformat = "0"
      }
     0.Line_Berg_Options([612,198],0,0,-1)
      {
      BDamp = "0"
      Interp1 = "1"
      F1 = "2000 [Hz]"
      TZ = "0.005 [ms]"
      TP = "0.005 [ms]"
      Inflen = "0"
      }
     }
    }
   -Bus-([1458,864],0,0,-1)
    {
    P1 = [0,0]
    P2 = [0,252]
    I = 1
    NAME = BUS 4
    BASKV = 25 [kV]
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   -Bus-([1188,1080],0,0,-1)
    {
    P1 = [0,0]
    P2 = [0,162]
    I = 6
    NAME = BUS 6
    BASKV = 25[kv]
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   -TLine-([702,1098],0,0,-1)
    {
    Name = "LINE_3"
    Date = 1785844090
    Freq = "50.0 [Hz]"
    Length = "20.0 [km]"
    Dim = 3
    Mode = 1
    Vertex="0,0;0,0;270,0;270,0"
    PageLayer(A/A4,Landscape,50,[768,386],5)
     {
     0.Line_ManualYZ([288,450],0,0,-1)
      {
      NCond = "3"
      PU = "1"
      Estim = "0"
      REst = "10.458"
      ZEst = "1.932"
      TEst = "1.392"
      LONGLN = "0"
      VR = "230 [kV]"
      MVA = "100 [MVA]"
      RPUP = ".6861e-7 [pu/m]"
      XLPUP = ".951e-6 [pu/m]"
      XCPUP = ".571e6 [pu*m]"
      RPUZ = ".7175e-6 [pu/m]"
      XLPUZ = ".251e-5 [pu/m]"
      XCPUZ = ".793e6 [pu*m]"
      RPUZM = "1.0e-6 [pu/m]"
      XLPUZM = ".1e-5 [pu/m]"
      XCPUZM = ".756e6 [pu*m]"
      RP = "0.3e-3 [ohm/m]"
      XLP = "0.25e-3[ohm/m]"
      XCP = "280.1 [Mohm*m]"
      RZ = "0.75e-3 [ohm/m]"
      XLZ = "1.1740e-3 [ohm/m]"
      XCZ = "461.2546 [Mohm*m]"
      RZM = ".295e-3 [ohm/m]"
      XLZM = ".10e-2 [ohm/m]"
      XCZM = "400.0 [Mohm*m]"
      RTP = ".36294e-4 [ohm/m]"
      TTP = "3.425049e-9 [s/m]"
      ZTP = "390.1416 [ohm]"
      RTZ = ".37958e-3 [ohm/m]"
      TTZ = "4.767013e-9 [s/m]"
      ZTZ = "753.5955 [ohm]"
      RTZM = ".3e-4 [ohm/m]"
      TTZM = "4.0e-9 [s/m]"
      ZTZM = "600 [ohm]"
      VR2 = "230 [kV]"
      MVA2 = "100 [MVA]"
      RPUP2 = ".6861e-7 [pu/m]"
      XLPUP2 = ".951e-6 [pu/m]"
      BPUP2 = "1.75131e-6 [pu/m]"
      RPUZ2 = ".7175e-6 [pu/m]"
      XLPUZ2 = ".251e-5 [pu/m]"
      BPUZ2 = "1.26103e-6 [pu/m]"
      RPUZM2 = "1.0e-6 [pu/m]"
      XLPUZM2 = ".1e-5 [pu/m]"
      BPUZM2 = "1.32275e-6 [pu/m]"
      fname = "inputYZ.txt"
      path = "0"
      dformat = "0"
      }
     0.Line_Berg_Options([612,198],0,0,-1)
      {
      BDamp = "0"
      Interp1 = "1"
      F1 = "2000 [Hz]"
      TZ = "0.005 [ms]"
      TP = "0.005 [ms]"
      Inflen = "0"
      }
     }
    }
   0.breaker3([1314,1098],4,0,240)
    {
    Ctrl = "0"
    OPCUR = "0"
    ENAB = "0"
    CLVL = "0.0"
    View = "1"
    ViewB = "1"
    DisPQ = "1"
    NAME = "BRK2n"
    NAMEA = "BRKA"
    NAMEB = "BRKB"
    NAMEC = "BRKC"
    ROFF = "1.0e6 [ohm]"
    RON = "0.1 [ohm]"
    PRER = "0.5 [ohm]"
    TDA = "0.0 [s]"
    TDB = "0.0 [s]"
    TDC = "0.0 [s]"
    TDRA = "0.05 [s]"
    TDRB = "0.05 [s]"
    TDRC = "0.05 [s]"
    PostIns = "0"
    TDBOA = "0.005"
    IBRA = ""
    IBRB = ""
    IBRC = ""
    IBR0 = ""
    SBRA = ""
    SBRB = ""
    SBRC = ""
    BP = ""
    BQ = ""
    BOpen1 = "0"
    BOpen2 = "0"
    BOpen3 = "0"
    P = "0"
    Q = "0"
    }
   0.xfmr-3p2w([1134,1314],0,0,-1)
    {
    Name = "T3"
    Tmva = "20.0 [MVA]"
    f = "50.0 [Hz]"
    YD1 = "1"
    YD2 = "0"
    Lead = "1"
    Xl = "0.103 [p.u.]"
    Ideal = "1"
    NLL = "0.0 [p.u.]"
    CuL = "0.000177 [p.u.]"
    Tap = "0"
    View = "1"
    Dtls = "1"
    V1 = "25.0 [kV]"
    V2 = "0.32 [kV]"
    Enab = "1"
    Sat = "1"
    Xair = "0.1 [p.u.]"
    Tdc = "1.0 [sec]"
    Xknee = "1.25 [p.u.]"
    Txk = "0.1 [sec]"
    Im1 = "1 [%]"
    ILA1 = ""
    ILB1 = ""
    ILC1 = ""
    IAB1 = ""
    IBC1 = ""
    ICA1 = ""
    ILA2 = ""
    ILB2 = ""
    ILC2 = ""
    IAB2 = ""
    IBC2 = ""
    ICA2 = ""
    IMA = ""
    IMB = ""
    IMC = ""
    FLXA = ""
    FLXB = ""
    FLXC = ""
    IMAB = ""
    IMBC = ""
    IMCA = ""
    FLXAB = ""
    FLXBC = ""
    FLXCA = ""
    }
   -Wire-([1080,1314],0,0,-1)
    {
    Vertex="0,0;-108,0"
    }
   -TLine-([1008,1098],0,0,-1)
    {
    Name = "LINE_4"
    Date = 1785844090
    Freq = "50.0 [Hz]"
    Length = "20.0 [km]"
    Dim = 3
    Mode = 1
    Vertex="0,0;18,0;144,0;180,0"
    PageLayer(A/A4,Landscape,50,[768,386],5)
     {
     0.Line_ManualYZ([288,450],0,0,-1)
      {
      NCond = "3"
      PU = "1"
      Estim = "0"
      REst = "10.458"
      ZEst = "1.932"
      TEst = "1.392"
      LONGLN = "0"
      VR = "230 [kV]"
      MVA = "100 [MVA]"
      RPUP = ".6861e-7 [pu/m]"
      XLPUP = ".951e-6 [pu/m]"
      XCPUP = ".571e6 [pu*m]"
      RPUZ = ".7175e-6 [pu/m]"
      XLPUZ = ".251e-5 [pu/m]"
      XCPUZ = ".793e6 [pu*m]"
      RPUZM = "1.0e-6 [pu/m]"
      XLPUZM = ".1e-5 [pu/m]"
      XCPUZM = ".756e6 [pu*m]"
      RP = "0.3e-3 [ohm/m]"
      XLP = "0.25e-3[ohm/m]"
      XCP = "280.1 [Mohm*m]"
      RZ = "0.75e-3 [ohm/m]"
      XLZ = "1.1740e-3 [ohm/m]"
      XCZ = "461.2546 [Mohm*m]"
      RZM = ".295e-3 [ohm/m]"
      XLZM = ".10e-2 [ohm/m]"
      XCZM = "400.0 [Mohm*m]"
      RTP = ".36294e-4 [ohm/m]"
      TTP = "3.425049e-9 [s/m]"
      ZTP = "390.1416 [ohm]"
      RTZ = ".37958e-3 [ohm/m]"
      TTZ = "4.767013e-9 [s/m]"
      ZTZ = "753.5955 [ohm]"
      RTZM = ".3e-4 [ohm/m]"
      TTZM = "4.0e-9 [s/m]"
      ZTZM = "600 [ohm]"
      VR2 = "230 [kV]"
      MVA2 = "100 [MVA]"
      RPUP2 = ".6861e-7 [pu/m]"
      XLPUP2 = ".951e-6 [pu/m]"
      BPUP2 = "1.75131e-6 [pu/m]"
      RPUZ2 = ".7175e-6 [pu/m]"
      XLPUZ2 = ".251e-5 [pu/m]"
      BPUZ2 = "1.26103e-6 [pu/m]"
      RPUZM2 = "1.0e-6 [pu/m]"
      XLPUZM2 = ".1e-5 [pu/m]"
      BPUZM2 = "1.32275e-6 [pu/m]"
      fname = "inputYZ.txt"
      path = "0"
      dformat = "0"
      }
     0.Line_Berg_Options([612,198],0,0,-1)
      {
      BDamp = "0"
      Interp1 = "1"
      F1 = "2000 [Hz]"
      TZ = "0.005 [ms]"
      TP = "0.005 [ms]"
      Inflen = "0"
      }
     }
    }
   0.breaker3([1062,1224],4,0,330)
    {
    Ctrl = "0"
    OPCUR = "0"
    ENAB = "0"
    CLVL = "0.0"
    View = "1"
    ViewB = "1"
    DisPQ = "1"
    NAME = "BRK3n"
    NAMEA = "BRKA"
    NAMEB = "BRKB"
    NAMEC = "BRKC"
    ROFF = "1.0e6 [ohm]"
    RON = "0.1 [ohm]"
    PRER = "0.5 [ohm]"
    TDA = "0.0 [s]"
    TDB = "0.0 [s]"
    TDC = "0.0 [s]"
    TDRA = "0.05 [s]"
    TDRB = "0.05 [s]"
    TDRC = "0.05 [s]"
    PostIns = "0"
    TDBOA = "0.005"
    IBRA = ""
    IBRB = ""
    IBRC = ""
    IBR0 = ""
    SBRA = ""
    SBRB = ""
    SBRC = ""
    BP = ""
    BQ = ""
    BOpen1 = "0"
    BOpen2 = "0"
    BOpen3 = "0"
    P = "0"
    Q = "0"
    }
   -Wire-([1008,1224],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   -Wire-([1224,1098],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   0.voltmetergnd([1458,1116],0,0,260)
    {
    Name = "E4"
    }
   0.voltmetergnd([1188,1242],0,0,370)
    {
    Name = "E6"
    }
   0.ammeter([972,918],0,0,120)
    {
    Name = "i3"
    }
   0.ammeter([1188,918],0,0,130)
    {
    Name = "i6"
    }
   0.ammeter([1188,1098],0,0,230)
    {
    Name = "i7"
    }
   0.ammeter([972,1098],0,0,220)
    {
    Name = "i4"
    }
   0.ammeter([972,1224],0,0,310)
    {
    Name = "i5"
    }
   0.datalabel([1458,1656],4,0,-1)
    {
    Name = "ENAB2"
    }
   0.unity([1458,1656],4,0,1220)
    {
    IType = "2"
    OType = "1"
    }
   0.radiolink([1458,1656],4,0,1570)
    {
    Source = ""
    Name = "ENAB2"
    dim = "1"
    Mode = "1"
    Type = "1"
    }
   -Wire-([1476,1440],0,0,-1)
    {
    Vertex="0,0;-162,0"
    }
   -Wire-([1170,1314],0,0,-1)
    {
    Vertex="0,0;144,0"
    }
   -Wire-([1458,1332],0,0,-1)
    {
    Vertex="0,0;-18,0"
    }
   0.datalabel([1530,1512],7,0,-1)
    {
    Name = "W2"
    }
   0.hydro_gov([1494,1548],4,0,1270)
    {
    f = "50.0 [Hz]"
    T1 = "0.88"
    T2 = "3.7"
    T3 = "0.44"
    T4 = "0.02 [s]"
    T5 = "0.01 [s]"
    T6 = "0.01 [s]"
    TS = "0.05 [s]"
    C1 = "4.8 [s/pu]"
    C2 = "0.1 [s]"
    C3 = "0.08"
    C4 = "0.22 [pu/s]"
    C5 = "0.0"
    C6 = "0.01 [s]"
    Tmax = ".895"
    Tm0s = "0.02 [s]"
    Enab = "ENAB2"
    }
   -Wire-([1602,1512],0,0,-1)
    {
    Vertex="0,0;-36,0"
    }
   0.datalabel([1494,1512],4,0,-1)
    {
    Name = "Tm2"
    }
   -Wire-([1494,1368],0,0,-1)
    {
    Vertex="0,0;-36,0"
    }
   0.datalabel([1458,1368],6,0,-1)
    {
    Name = "If2"
    }
   -Wire-([1566,1368],0,0,-1)
    {
    Vertex="0,0;-36,0"
    }
   0.datalabel([1566,1368],6,0,-1)
    {
    Name = "Ef2"
    }
   0.datalabel([1458,1512],4,0,-1)
    {
    Name = "Tm02"
    }
   0.datalabel([1602,1512],6,0,-1)
    {
    Name = "Tm02"
    }
   0.exc_scrx([1494,1332],4,0,1290)
    {
    T1 = "0.02 [s]"
    Ta = "1.5 [s]"
    Tb = "1.0 [s]"
    Te = "0.02 [s]"
    K = "100 [pu]"
    Emax = "5 [pu]"
    Emin = "-5 [pu]"
    Vbase = "12.7 [kV]"
    Ibase = "13.12 [kA]"
    Rrev = "15000 [ohm]"
    IBSF = "1"
    IRef = "0"
    Enab = "ENAB2"
    IExst = "0"
    View = "1"
    }
   0.nodeloop([1440,1440],4,0,450)
    {
    View = "1"
    }
   -Wire-([1440,1404],0,0,-1)
    {
    Vertex="0,0;0,-72"
    }
   0.sync_machine([1494,1440],4,0,1280)
    {
    Name = "HG2"
    Nqaxw = "1"
    Cnfg = "0"
    MM = "1"
    CfRa = "0"
    MSat = "0"
    icTyp = "1"
    Iscl = "1"
    View = "1"
    itrfa = "0"
    izro = "0"
    Icsp = "0"
    Icmp = "0"
    Immd = "0"
    Ifmlt = "0"
    Term = "0"
    Ts = "0.02 [s]"
    Iexc = "0"
    Igov = "1"
    Ospd = "0"
    machsw = "1"
    Enab = "ENAB2"
    npadjs = "0"
    pset = "0.0 [MW]"
    nftrsw = "0"
    hmult = "1.0"
    sdmftr = "1.0"
    sdmspd = "1.0"
    npadjm = "0"
    fldmlt = "1.0"
    nfldsw = "0"
    Vbase = "1.385 [kV]"
    Ibase = "0.175 [kA]"
    OMO = "314.2 [rad/s]"
    H = "24.0 [s]"
    D = "0.04 [pu]"
    RNeut = "1.0E5 [pu]"
    XNeut = "0 [pu]"
    Ri = "200.0 [pu]"
    NOM = "1.0"
    Rs1 = "0.0025 [pu]"
    XS1 = "0.14 [pu]"
    XMD0 = "1.66 [pu]"
    R2D = "0.00043 [pu]"
    X2D = "0.2004 [pu]"
    R3D = "0.0051 [pu]"
    X3D = "0.0437 [pu]"
    X230 = "0.0 [pu]"
    XMQ = "0.91 [pu]"
    R2Q = "0.00842 [pu]"
    X2Q = "0.106 [pu]"
    R3Q = "8.1942E-03 [pu]"
    X3Q = "9.4199E-02 [pu]"
    X231 = "0.0 [pu]"
    Ra = "0.0 [pu]"
    Ta = "0.278 [s]"
    Xp = "0.15 [pu]"
    Xd = "3.81 [pu]"
    Xd' = "0.3 [pu]"
    Tdo' = "4[s]"
    Xd'' = "0.230 [pu]"
    Tdo'' = "0.03 [s]"
    Gfld = "1.0E+2 [pu]"
    Xkf = "0.0 [pu]"
    Xq = "1.76 [pu]"
    Xq' = "0.228 [pu]"
    Tqo' = "0.85 [s]"
    Xq'' = "0.25 [pu]"
    Tqo'' = "0.03 [s]"
    AGFC = "1.0"
    X1 = "0.0"
    Y1 = "0.0 [pu]"
    X2 = "0.5"
    Y2 = "0.5 [pu]"
    X3 = "0.8"
    Y3 = "0.79 [pu]"
    X4 = "1.0"
    Y4 = "0.947 [pu]"
    X5 = "1.2"
    Y5 = "1.076 [pu]"
    X6 = "1.5"
    Y6 = "1.2 [pu]"
    X7 = "1.8"
    Y7 = "1.26 [pu]"
    X8 = "2.2"
    Y8 = "1.32 [pu]"
    X9 = "3.2"
    Y9 = "1.53 [pu]"
    X10 = "4.2"
    Y10 = "1.74 [pu]"
    VT = "1.0 [pu]"
    Pheta = "0.007 [rad]"
    Trmpv = "0.1 [s]"
    Sysfl = "100.0 [pu]"
    Ptcon = "0.2 [s]"
    P0 = "4 [MW]"
    Q0 = "0.0 [MVAR]"
    Theti = "3.141592 [rad]"
    Idi = "0.0 [pu]"
    Iqi = "0.0 [pu]"
    Ifi = "0.0 [pu]"
    Spdi = "1.0 [pu]"
    POut = ""
    QOut = ""
    Vneut = ""
    Cneut = ""
    Lang = ""
    Theta = ""
    Wang = ""
    Tesmt = ""
    PQscl = "0"
    InExc = "InitEx1"
    InGov = "InitGv1"
    Mon1 = "1"
    Chn1 = ""
    Mon2 = "1"
    Chn2 = ""
    Mon3 = "1"
    Chn3 = ""
    Mon4 = "1"
    Chn4 = ""
    Mon5 = "1"
    Chn5 = ""
    Mon6 = "1"
    Chn6 = ""
    }
   0.annotation([1530,1692],4,0,-1)
    {
    AL1 = "RELEASE ALL M/Cs"
    AL2 = "@ 6 SECOND"
    }
   0.compare([1530,1656],4,0,970)
    {
    X = ".5"
    OL = "0"
    OH = "1"
    INTR = "0"
    }
   0.time-sig([1602,1656],4,0,510)
    {
    }
   0.const([1602,1332],4,0,410)
    {
    Name = ""
    Value = "1.01"
    }
   0.const([1602,1548],4,0,490)
    {
    Name = ""
    Value = "1.0"
    }
   0.ground([1134,1350],1,0,-1)
    {
    }
   -Wire-([1098,1224],0,0,-1)
    {
    Vertex="0,0;90,0"
    }
   -Wire-([1350,1098],0,0,-1)
    {
    Vertex="0,0;108,0"
    }
   0.tbreakn([702,864],0,0,90)
    {
    NUMS = "1"
    INIT = "0"
    TO1 = "11.0 [s]"
    TO2 = "1.05 [s]"
    }
   0.datalabel([648,864],0,0,-1)
    {
    Name = "BRK2n"
    }
   -Wire-([648,864],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.tbreakn([918,810],0,0,80)
    {
    NUMS = "1"
    INIT = "0"
    TO1 = "11.0 [s]"
    TO2 = "1.05 [s]"
    }
   0.datalabel([864,810],0,0,-1)
    {
    Name = "BRK3n"
    }
   -Wire-([864,810],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   -Wire-([1188,1224],0,0,-1)
    {
    Vertex="0,0;504,0"
    }
   -Wire-([1908,594],0,0,-1)
    {
    Vertex="0,0;0,18"
    }
   0.datalabel([2088,522],6,0,-1)
    {
    Name = "W1"
    }
   0.hydro_gov([2124,558],7,0,1250)
    {
    f = "50.0 [Hz]"
    T1 = "0.88"
    T2 = "3.7"
    T3 = "0.44"
    T4 = "0.02 [s]"
    T5 = "0.01 [s]"
    T6 = "0.01 [s]"
    TS = "0.05 [s]"
    C1 = "4.8 [s/pu]"
    C2 = "0.1 [s]"
    C3 = "0.08"
    C4 = "0.22 [pu/s]"
    C5 = "0.0"
    C6 = "0.01 [s]"
    Tmax = ".895"
    Tm0s = "0.02 [s]"
    Enab = "ENAB1"
    }
   -Wire-([2088,450],0,0,-1)
    {
    Vertex="0,0;0,36"
    }
   0.datalabel([2088,558],7,0,-1)
    {
    Name = "Tm1"
    }
   -Wire-([1944,558],0,0,-1)
    {
    Vertex="0,0;0,36"
    }
   0.datalabel([1944,594],5,0,-1)
    {
    Name = "If1"
    }
   -Wire-([1944,486],0,0,-1)
    {
    Vertex="0,0;0,36"
    }
   0.datalabel([1944,486],5,0,-1)
    {
    Name = "Ef1"
    }
   0.datalabel([2088,594],7,0,-1)
    {
    Name = "Tm01"
    }
   0.datalabel([2088,450],5,0,-1)
    {
    Name = "Tm01"
    }
   0.exc_scrx([1908,558],7,0,1230)
    {
    T1 = "0.02 [s]"
    Ta = "1.5 [s]"
    Tb = "1.0 [s]"
    Te = "0.02 [s]"
    K = "100 [pu]"
    Emax = "5 [pu]"
    Emin = "-5 [pu]"
    Vbase = "12.7 [kV]"
    Ibase = "13.12 [kA]"
    Rrev = "15000 [ohm]"
    IBSF = "1"
    IRef = "0"
    Enab = "ENAB1"
    IExst = "0"
    View = "1"
    }
   0.nodeloop([2016,612],7,0,60)
    {
    View = "1"
    }
   -Wire-([1980,612],0,0,-1)
    {
    Vertex="0,0;-72,0"
    }
   0.sync_machine([2016,558],7,0,1240)
    {
    Name = "HG1"
    Nqaxw = "1"
    Cnfg = "0"
    MM = "1"
    CfRa = "0"
    MSat = "0"
    icTyp = "1"
    Iscl = "1"
    View = "1"
    itrfa = "0"
    izro = "0"
    Icsp = "0"
    Icmp = "0"
    Immd = "0"
    Ifmlt = "0"
    Term = "0"
    Ts = "0.02 [s]"
    Iexc = "0"
    Igov = "1"
    Ospd = "0"
    machsw = "1"
    Enab = "ENAB2"
    npadjs = "0"
    pset = "0.0 [MW]"
    nftrsw = "0"
    hmult = "1.0"
    sdmftr = "1.0"
    sdmspd = "1.0"
    npadjm = "0"
    fldmlt = "1.0"
    nfldsw = "0"
    Vbase = "3.810 [kV]"
    Ibase = "0.175 [kA]"
    OMO = "314.2 [rad/s]"
    H = "24.0 [s]"
    D = "0.04 [pu]"
    RNeut = "1.0E5 [pu]"
    XNeut = "0 [pu]"
    Ri = "200.0 [pu]"
    NOM = "1.0"
    Rs1 = "0.0025 [pu]"
    XS1 = "0.14 [pu]"
    XMD0 = "1.66 [pu]"
    R2D = "0.00043 [pu]"
    X2D = "0.2004 [pu]"
    R3D = "0.0051 [pu]"
    X3D = "0.0437 [pu]"
    X230 = "0.0 [pu]"
    XMQ = "0.91 [pu]"
    R2Q = "0.00842 [pu]"
    X2Q = "0.106 [pu]"
    R3Q = "8.1942E-03 [pu]"
    X3Q = "9.4199E-02 [pu]"
    X231 = "0.0 [pu]"
    Ra = "0.0 [pu]"
    Ta = "0.278 [s]"
    Xp = "0.15 [pu]"
    Xd = "3.81 [pu]"
    Xd' = "0.3 [pu]"
    Tdo' = "4[s]"
    Xd'' = "0.230 [pu]"
    Tdo'' = "0.03 [s]"
    Gfld = "1.0E+2 [pu]"
    Xkf = "0.0 [pu]"
    Xq = "1.76 [pu]"
    Xq' = "0.228 [pu]"
    Tqo' = "0.85 [s]"
    Xq'' = "0.25 [pu]"
    Tqo'' = "0.03 [s]"
    AGFC = "1.0"
    X1 = "0.0"
    Y1 = "0.0 [pu]"
    X2 = "0.5"
    Y2 = "0.5 [pu]"
    X3 = "0.8"
    Y3 = "0.79 [pu]"
    X4 = "1.0"
    Y4 = "0.947 [pu]"
    X5 = "1.2"
    Y5 = "1.076 [pu]"
    X6 = "1.5"
    Y6 = "1.2 [pu]"
    X7 = "1.8"
    Y7 = "1.26 [pu]"
    X8 = "2.2"
    Y8 = "1.32 [pu]"
    X9 = "3.2"
    Y9 = "1.53 [pu]"
    X10 = "4.2"
    Y10 = "1.74 [pu]"
    VT = "1.0 [pu]"
    Pheta = "0.007 [rad]"
    Trmpv = "0.1 [s]"
    Sysfl = "100.0 [pu]"
    Ptcon = "0.2 [s]"
    P0 = "4 [MW]"
    Q0 = "0.0 [MVAR]"
    Theti = "3.141592 [rad]"
    Idi = "0.0 [pu]"
    Iqi = "0.0 [pu]"
    Ifi = "0.0 [pu]"
    Spdi = "1.0 [pu]"
    POut = ""
    QOut = ""
    Vneut = ""
    Cneut = ""
    Lang = ""
    Theta = ""
    Wang = ""
    Tesmt = ""
    PQscl = "0"
    InExc = "InitEx2"
    InGov = "InitGv2"
    Mon1 = "1"
    Chn1 = ""
    Mon2 = "1"
    Chn2 = ""
    Mon3 = "1"
    Chn3 = ""
    Mon4 = "1"
    Chn4 = ""
    Mon5 = "1"
    Chn5 = ""
    Mon6 = "1"
    Chn6 = ""
    }
   0.annotation([2250,522],7,0,-1)
    {
    AL1 = "RELEASE ALL M/Cs"
    AL2 = "@ 6 SECOND"
    }
   0.compare([2214,558],7,0,40)
    {
    X = ".5"
    OL = "0"
    OH = "1"
    INTR = "0"
    }
   0.datalabel([2214,630],7,0,-1)
    {
    Name = "ENAB1"
    }
   0.time-sig([2214,486],7,0,30)
    {
    }
   0.unity([2214,630],7,0,70)
    {
    IType = "2"
    OType = "1"
    }
   0.radiolink([2214,630],7,0,1730)
    {
    Source = ""
    Name = "ENAB1"
    dim = "1"
    Mode = "1"
    Type = "1"
    }
   0.const([1908,450],7,0,10)
    {
    Name = ""
    Value = "1.01"
    }
   0.const([2124,450],7,0,20)
    {
    Name = ""
    Value = "1.0"
    }
   0.ground([1980,756],2,0,-1)
    {
    }
   -Bus-([1926,684],0,0,-1)
    {
    P1 = [0,0]
    P2 = [162,0]
    I = 1
    NAME = BUS1G
    BASKV = 0
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   -Wire-([2016,594],0,0,-1)
    {
    Vertex="0,0;0,90"
    }
   0.voltmetergnd([2106,900],0,0,170)
    {
    Name = "E8"
    }
   -Wire-([2016,702],0,0,-1)
    {
    Vertex="0,0;0,-18"
    }
   0.xfmr-3p2w([2016,756],1,0,-1)
    {
    Name = "T2"
    Tmva = "2.0 [MVA]"
    f = "50.0 [Hz]"
    YD1 = "1"
    YD2 = "0"
    Lead = "1"
    Xl = "0.100 [p.u.]"
    Ideal = "1"
    NLL = "0.0 [p.u.]"
    CuL = "0.00177 [p.u.]"
    Tap = "0"
    View = "1"
    Dtls = "1"
    V1 = "6.60 [kV]"
    V2 = "11.00 [kV]"
    Enab = "1"
    Sat = "1"
    Xair = "0.1 [p.u.]"
    Tdc = "1.0 [sec]"
    Xknee = "1.25 [p.u.]"
    Txk = "0.1 [sec]"
    Im1 = "1 [%]"
    ILA1 = ""
    ILB1 = ""
    ILC1 = ""
    IAB1 = ""
    IBC1 = ""
    ICA1 = ""
    ILA2 = ""
    ILB2 = ""
    ILC2 = ""
    IAB2 = ""
    IBC2 = ""
    ICA2 = ""
    IMA = ""
    IMB = ""
    IMC = ""
    FLXA = ""
    FLXB = ""
    FLXC = ""
    IMAB = ""
    IMBC = ""
    IMCA = ""
    FLXAB = ""
    FLXBC = ""
    FLXCA = ""
    }
   -Wire-([1458,918],0,0,-1)
    {
    Vertex="0,0;270,0"
    }
   -Wire-([2016,900],0,0,-1)
    {
    Vertex="0,0;0,-18"
    }
   -TLine-([1728,918],0,0,-1)
    {
    Name = "LINEG"
    Date = 1785818702
    Freq = "50.0 [Hz]"
    Length = "1.0 [km]"
    Dim = 3
    Mode = 1
    Vertex="0,0;0,0;180,0;180,0"
    PageLayer(A/A4,Landscape,50,[768,386],5)
     {
     0.Line_ManualYZ([288,450],0,0,-1)
      {
      NCond = "3"
      PU = "1"
      Estim = "0"
      REst = "10.458"
      ZEst = "1.932"
      TEst = "1.392"
      LONGLN = "0"
      VR = "230 [kV]"
      MVA = "100 [MVA]"
      RPUP = ".6861e-7 [pu/m]"
      XLPUP = ".951e-6 [pu/m]"
      XCPUP = ".571e6 [pu*m]"
      RPUZ = ".7175e-6 [pu/m]"
      XLPUZ = ".251e-5 [pu/m]"
      XCPUZ = ".793e6 [pu*m]"
      RPUZM = "1.0e-6 [pu/m]"
      XLPUZM = ".1e-5 [pu/m]"
      XCPUZM = ".756e6 [pu*m]"
      RP = "0.3e-3 [ohm/m]"
      XLP = "0.25e-3[ohm/m]"
      XCP = "280.1 [Mohm*m]"
      RZ = "0.75e-3 [ohm/m]"
      XLZ = "1.1740e-3 [ohm/m]"
      XCZ = "461.2546 [Mohm*m]"
      RZM = ".295e-3 [ohm/m]"
      XLZM = ".10e-2 [ohm/m]"
      XCZM = "400.0 [Mohm*m]"
      RTP = ".36294e-4 [ohm/m]"
      TTP = "3.425049e-9 [s/m]"
      ZTP = "390.1416 [ohm]"
      RTZ = ".37958e-3 [ohm/m]"
      TTZ = "4.767013e-9 [s/m]"
      ZTZ = "753.5955 [ohm]"
      RTZM = ".3e-4 [ohm/m]"
      TTZM = "4.0e-9 [s/m]"
      ZTZM = "600 [ohm]"
      VR2 = "230 [kV]"
      MVA2 = "100 [MVA]"
      RPUP2 = ".6861e-7 [pu/m]"
      XLPUP2 = ".951e-6 [pu/m]"
      BPUP2 = "1.75131e-6 [pu/m]"
      RPUZ2 = ".7175e-6 [pu/m]"
      XLPUZ2 = ".251e-5 [pu/m]"
      BPUZ2 = "1.26103e-6 [pu/m]"
      RPUZM2 = "1.0e-6 [pu/m]"
      XLPUZM2 = ".1e-5 [pu/m]"
      BPUZM2 = "1.32275e-6 [pu/m]"
      fname = "inputYZ.txt"
      path = "0"
      dformat = "0"
      }
     0.Line_Berg_Options([612,198],0,0,-1)
      {
      BDamp = "0"
      Interp1 = "1"
      F1 = "2000 [Hz]"
      TZ = "0.005 [ms]"
      TP = "0.005 [ms]"
      Inflen = "0"
      }
     }
    }
   -Wire-([1908,918],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.ammeter([2016,918],4,0,190)
    {
    Name = "i8"
    }
   -Bus-([1944,900],0,0,-1)
    {
    P1 = [0,0]
    P2 = [162,0]
    I = 1
    NAME = BUS3G
    BASKV = 0
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   -Wire-([2016,918],0,0,-1)
    {
    Vertex="0,0;0,-18"
    }
   0.breaker3([2016,846],5,0,140)
    {
    Ctrl = "0"
    OPCUR = "0"
    ENAB = "0"
    CLVL = "0.0"
    View = "1"
    ViewB = "1"
    DisPQ = "1"
    NAME = "BRK4n"
    NAMEA = "BRKA"
    NAMEB = "BRKB"
    NAMEC = "BRKC"
    ROFF = "1.0e6 [ohm]"
    RON = "0.1 [ohm]"
    PRER = "0.5 [ohm]"
    TDA = "0.0 [s]"
    TDB = "0.0 [s]"
    TDC = "0.0 [s]"
    TDRA = "0.05 [s]"
    TDRB = "0.05 [s]"
    TDRC = "0.05 [s]"
    PostIns = "0"
    TDBOA = "0.005"
    IBRA = ""
    IBRB = ""
    IBRC = ""
    IBR0 = ""
    SBRA = ""
    SBRB = ""
    SBRC = ""
    BP = ""
    BQ = ""
    BOpen1 = "0"
    BOpen2 = "0"
    BOpen3 = "0"
    P = "0"
    Q = "0"
    }
   -Wire-([2016,810],0,0,-1)
    {
    Vertex="0,0;0,-18"
    }
   -TLine-([1008,918],0,0,-1)
    {
    Name = "LINE_1"
    Date = 1785844090
    Freq = "50.0 [Hz]"
    Length = "20.0 [km]"
    Dim = 3
    Mode = 1
    Vertex="0,0;0,0;180,0;180,0"
    PageLayer(A/A4,Landscape,50,[768,386],5)
     {
     0.Line_ManualYZ([288,450],0,0,-1)
      {
      NCond = "3"
      PU = "1"
      Estim = "0"
      REst = "10.458"
      ZEst = "1.932"
      TEst = "1.392"
      LONGLN = "0"
      VR = "230 [kV]"
      MVA = "100 [MVA]"
      RPUP = ".6861e-7 [pu/m]"
      XLPUP = ".951e-6 [pu/m]"
      XCPUP = ".571e6 [pu*m]"
      RPUZ = ".7175e-6 [pu/m]"
      XLPUZ = ".251e-5 [pu/m]"
      XCPUZ = ".793e6 [pu*m]"
      RPUZM = "1.0e-6 [pu/m]"
      XLPUZM = ".1e-5 [pu/m]"
      XCPUZM = ".756e6 [pu*m]"
      RP = "0.3e-3 [ohm/m]"
      XLP = "0.25e-3[ohm/m]"
      XCP = "280.1 [Mohm*m]"
      RZ = "0.75e-3 [ohm/m]"
      XLZ = "1.1740e-3 [ohm/m]"
      XCZ = "461.2546 [Mohm*m]"
      RZM = ".295e-3 [ohm/m]"
      XLZM = ".10e-2 [ohm/m]"
      XCZM = "400.0 [Mohm*m]"
      RTP = ".36294e-4 [ohm/m]"
      TTP = "3.425049e-9 [s/m]"
      ZTP = "390.1416 [ohm]"
      RTZ = ".37958e-3 [ohm/m]"
      TTZ = "4.767013e-9 [s/m]"
      ZTZ = "753.5955 [ohm]"
      RTZM = ".3e-4 [ohm/m]"
      TTZM = "4.0e-9 [s/m]"
      ZTZM = "600 [ohm]"
      VR2 = "230 [kV]"
      MVA2 = "100 [MVA]"
      RPUP2 = ".6861e-7 [pu/m]"
      XLPUP2 = ".951e-6 [pu/m]"
      BPUP2 = "1.75131e-6 [pu/m]"
      RPUZ2 = ".7175e-6 [pu/m]"
      XLPUZ2 = ".251e-5 [pu/m]"
      BPUZ2 = "1.26103e-6 [pu/m]"
      RPUZM2 = "1.0e-6 [pu/m]"
      XLPUZM2 = ".1e-5 [pu/m]"
      BPUZM2 = "1.32275e-6 [pu/m]"
      fname = "inputYZ.txt"
      path = "0"
      dformat = "0"
      }
     0.Line_Berg_Options([612,198],0,0,-1)
      {
      BDamp = "0"
      Interp1 = "1"
      F1 = "2000 [Hz]"
      TZ = "0.005 [ms]"
      TP = "0.005 [ms]"
      Inflen = "0"
      }
     }
    }
   -Bus-([1314,1296],0,0,-1)
    {
    P1 = [0,0]
    P2 = [0,162]
    I = 1
    NAME = BUS2G
    BASKV = 0.32 [kv]
    IDE = 0
    GL = 0
    BL = 0
    AREA = 1
    ZONE = 0
    VM = 0
    VA = 0
    OWNER = 1
    }
   0.tbreakn([1260,684],0,0,50)
    {
    NUMS = "1"
    INIT = "0"
    TO1 = "11.0 [s]"
    TO2 = "1.05 [s]"
    }
   0.datalabel([1206,684],0,0,-1)
    {
    Name = "BRK4n"
    }
   -Wire-([1206,684],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.fft([342,1980],0,0,980)
    {
    Type = "3"
    Size = "0"
    F = "50.0 [Hz]"
    AMod = "0"
    PMod = "0"
    PModCS = "0"
    Filt = "1"
    Track = "0"
    Enab = "1"
    Fout = ""
    }
   0.datalabel([234,1944],0,0,-1)
    {
    Name = "E1_a"
    }
   0.datalabel([234,1980],0,0,-1)
    {
    Name = "E1_b"
    }
   0.datalabel([234,2016],0,0,-1)
    {
    Name = "E1_c"
    }
   -Wire-([234,1944],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([234,1980],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([234,2016],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.datalabel([450,1944],0,0,-1)
    {
    Name = "E1_PP"
    }
   0.datalabel([450,1980],0,0,-1)
    {
    Name = "E1_NP"
    }
   0.datalabel([450,2016],0,0,-1)
    {
    Name = "E1_ZP"
    }
   0.datalabel([306,1854],0,0,-1)
    {
    Name = "E1_PM"
    }
   0.datalabel([342,1854],0,0,-1)
    {
    Name = "E1_NM"
    }
   0.datalabel([378,1854],0,0,-1)
    {
    Name = "E1_ZM"
    }
   -Wire-([306,1854],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([342,1854],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([378,1854],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([414,1944],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([414,1980],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([414,2016],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.pgb([666,1908],0,97455264,530)
    {
    Name = "E1_a"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([576,1836],0,0,-1)
    {
    Name = "E1"
    }
   -Wire-([576,1836],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([594,1908],0,0,520)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,1908],0,0,-1)
    {
    Name = "E1_a"
    }
   -Wire-([594,1908],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.datatap([594,1962],0,0,540)
    {
    Index = "2"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,1962],0,0,-1)
    {
    Name = "E1_b"
    }
   0.datatap([594,2034],0,0,570)
    {
    Index = "3"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,2034],0,0,-1)
    {
    Name = "E1_c"
    }
   -Wire-([576,1944],0,0,-1)
    {
    Vertex="0,0;0,-54"
    }
   -Wire-([576,2016],0,0,-1)
    {
    Vertex="0,0;0,-72"
    }
   0.pgb([666,1962],0,97452816,550)
    {
    Name = "E1_b"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.pgb([666,2034],0,97453224,590)
    {
    Name = "E1_c"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([594,1962],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   -Wire-([594,2034],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([918,1962],0,97456080,1560)
    {
    Name = "E1_PM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([828,1890],0,0,-1)
    {
    Name = "E1_PM"
    }
   -Wire-([828,1890],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([846,1962],0,0,990)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([846,1962],0,0,-1)
    {
    Name = "E1_PM1"
    }
   -Wire-([846,1962],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1512,1944],0,97458528,1530)
    {
    Name = "i1_PM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1422,1872],0,0,-1)
    {
    Name = "i1_PM"
    }
   -Wire-([1422,1872],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1440,1944],0,0,1350)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1440,1944],0,0,-1)
    {
    Name = "i1_PM1"
    }
   -Wire-([1440,1944],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.fft([360,3042],0,0,1180)
    {
    Type = "3"
    Size = "0"
    F = "50.0 [Hz]"
    AMod = "0"
    PMod = "0"
    PModCS = "0"
    Filt = "1"
    Track = "0"
    Enab = "1"
    Fout = ""
    }
   0.datalabel([234,3006],0,0,-1)
    {
    Name = "i7_a"
    }
   0.datalabel([234,3042],0,0,-1)
    {
    Name = "i7_b"
    }
   0.datalabel([234,3078],0,0,-1)
    {
    Name = "i7_c"
    }
   -Wire-([234,3006],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   -Wire-([234,3042],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   -Wire-([234,3078],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   0.datalabel([324,2934],0,0,-1)
    {
    Name = "i7_PM"
    }
   0.datalabel([360,2934],0,0,-1)
    {
    Name = "i7_NM"
    }
   0.datalabel([396,2934],0,0,-1)
    {
    Name = "i7_ZM"
    }
   0.datalabel([486,3006],0,0,-1)
    {
    Name = "i7_PP"
    }
   0.datalabel([486,3042],0,0,-1)
    {
    Name = "i7_NP"
    }
   0.datalabel([486,3078],0,0,-1)
    {
    Name = "i7_ZP"
    }
   -Wire-([432,3006],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   -Wire-([432,3042],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   -Wire-([432,3078],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   -Wire-([324,2970],0,0,-1)
    {
    Vertex="0,0;0,-36"
    }
   -Wire-([360,2970],0,0,-1)
    {
    Vertex="0,0;0,-36"
    }
   -Wire-([396,2970],0,0,-1)
    {
    Vertex="0,0;0,-36"
    }
   0.pgb([666,2970],0,97451184,900)
    {
    Name = "i7_a"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([576,2898],0,0,-1)
    {
    Name = "i7"
    }
   -Wire-([576,2898],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([594,2970],0,0,890)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,2970],0,0,-1)
    {
    Name = "i7_a"
    }
   -Wire-([594,2970],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.datatap([594,3024],0,0,910)
    {
    Index = "2"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,3024],0,0,-1)
    {
    Name = "i7_b"
    }
   0.datatap([594,3096],0,0,930)
    {
    Index = "3"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,3096],0,0,-1)
    {
    Name = "i7_c"
    }
   -Wire-([576,3006],0,0,-1)
    {
    Vertex="0,0;0,-54"
    }
   -Wire-([576,3078],0,0,-1)
    {
    Vertex="0,0;0,-72"
    }
   0.pgb([666,3024],0,98319920,920)
    {
    Name = "i7_b"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.pgb([666,3096],0,98323592,940)
    {
    Name = "i7_c"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([594,3024],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   -Wire-([594,3096],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   -Wire-([1458,1098],0,0,-1)
    {
    Vertex="0,0;162,0"
    }
   0.fft([360,2754],0,0,1140)
    {
    Type = "3"
    Size = "0"
    F = "50.0 [Hz]"
    AMod = "0"
    PMod = "0"
    PModCS = "0"
    Filt = "1"
    Track = "0"
    Enab = "1"
    Fout = ""
    }
   0.datalabel([252,2718],0,0,-1)
    {
    Name = "E6_a"
    }
   0.datalabel([252,2754],0,0,-1)
    {
    Name = "E6_b"
    }
   0.datalabel([252,2790],0,0,-1)
    {
    Name = "E6_c"
    }
   -Wire-([252,2718],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([252,2754],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([252,2790],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.datalabel([468,2718],0,0,-1)
    {
    Name = "E6_PP"
    }
   0.datalabel([468,2754],0,0,-1)
    {
    Name = "E6_NP"
    }
   0.datalabel([468,2790],0,0,-1)
    {
    Name = "E6_ZP"
    }
   0.datalabel([324,2628],0,0,-1)
    {
    Name = "E6_PM"
    }
   0.datalabel([360,2628],0,0,-1)
    {
    Name = "E6_NM"
    }
   0.datalabel([396,2628],0,0,-1)
    {
    Name = "E6_ZM"
    }
   -Wire-([324,2628],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([360,2628],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([396,2628],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([432,2718],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([432,2754],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([432,2790],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.pgb([684,2682],0,98317064,840)
    {
    Name = "E6_a"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([594,2610],0,0,-1)
    {
    Name = "E6"
    }
   -Wire-([594,2610],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([612,2682],0,0,830)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([612,2682],0,0,-1)
    {
    Name = "E6_a"
    }
   -Wire-([612,2682],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.datatap([612,2736],0,0,850)
    {
    Index = "2"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([612,2736],0,0,-1)
    {
    Name = "E6_b"
    }
   0.datatap([612,2808],0,0,870)
    {
    Index = "3"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([612,2808],0,0,-1)
    {
    Name = "E6_c"
    }
   -Wire-([594,2718],0,0,-1)
    {
    Vertex="0,0;0,-54"
    }
   -Wire-([594,2790],0,0,-1)
    {
    Vertex="0,0;0,-72"
    }
   0.pgb([684,2736],0,98312984,860)
    {
    Name = "E6_b"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.pgb([684,2808],0,98313392,880)
    {
    Name = "E6_c"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([612,2736],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   -Wire-([612,2808],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([972,2754],0,98315024,1410)
    {
    Name = "E6_PM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([882,2682],0,0,-1)
    {
    Name = "E6_PM"
    }
   -Wire-([882,2682],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([900,2754],0,0,1150)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([900,2754],0,0,-1)
    {
    Name = "E6_PM1"
    }
   -Wire-([900,2754],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.tfaultn([1566,1134],4,0,290)
    {
    TF = "1.0 [s]"
    DF = "2.0[s]"
    }
   0.tpflt([1638,1098],4,0,1620)
    {
    Ctype = "0"
    OpCur = "0"
    Grnd = "1"
    View = "1"
    CLVL = "0.0 [kA]"
    RON = "10.0 [ohm]"
    ROFF = "1.0E6 [ohm]"
    A = "1"
    B = "0"
    C = "0"
    G = "1"
    Ifla = ""
    Iflb = ""
    Iflc = ""
    AG1 = "0"
    }
   0.pgb([936,2214],0,98329712,1500)
    {
    Name = "E2_PM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([846,2142],0,0,-1)
    {
    Name = "E2_PM"
    }
   -Wire-([846,2142],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([864,2214],0,0,1040)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([864,2214],0,0,-1)
    {
    Name = "E2_PM1"
    }
   -Wire-([864,2214],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([954,2502],0,98327264,1470)
    {
    Name = "E4_PM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([864,2430],0,0,-1)
    {
    Name = "E4_PM"
    }
   -Wire-([864,2430],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([882,2502],0,0,1080)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([882,2502],0,0,-1)
    {
    Name = "E4_PM1"
    }
   -Wire-([882,2502],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1512,2502],0,98336240,1440)
    {
    Name = "i4_PM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1422,2430],0,0,-1)
    {
    Name = "i4_PM"
    }
   -Wire-([1422,2430],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1440,2502],0,0,1110)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1440,2502],0,0,-1)
    {
    Name = "i4_PM1"
    }
   -Wire-([1440,2502],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([972,3060],0,98328080,1380)
    {
    Name = "i7_PM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([882,2988],0,0,-1)
    {
    Name = "i7_PM"
    }
   -Wire-([882,2988],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([900,3060],0,0,1190)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([900,3060],0,0,-1)
    {
    Name = "i7_PM1"
    }
   -Wire-([900,3060],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1692,1944],0,98337464,1520)
    {
    Name = "i1_NM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1602,1872],0,0,-1)
    {
    Name = "i1_NM"
    }
   -Wire-([1602,1872],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1620,1944],0,0,1340)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1620,1944],0,0,-1)
    {
    Name = "i1_NM1"
    }
   -Wire-([1620,1944],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1692,2502],0,98324816,1430)
    {
    Name = "i4_NM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1602,2430],0,0,-1)
    {
    Name = "i4_NM"
    }
   -Wire-([1602,2430],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1620,2502],0,0,1120)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1620,2502],0,0,-1)
    {
    Name = "i4_NM1"
    }
   -Wire-([1620,2502],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1188,3060],0,98326040,1360)
    {
    Name = "i7_NM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1098,2988],0,0,-1)
    {
    Name = "i7_NM"
    }
   -Wire-([1098,2988],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1116,3060],0,0,1200)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1116,3060],0,0,-1)
    {
    Name = "i7_NM1"
    }
   -Wire-([1116,3060],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1116,1962],0,98335016,1540)
    {
    Name = "E1_NM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1026,1890],0,0,-1)
    {
    Name = "E1_NM"
    }
   -Wire-([1026,1890],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1044,1962],0,0,1000)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1044,1962],0,0,-1)
    {
    Name = "E1_NM1"
    }
   -Wire-([1044,1962],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1170,2754],0,98341544,1400)
    {
    Name = "E6_NM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1080,2682],0,0,-1)
    {
    Name = "E6_NM"
    }
   -Wire-([1080,2682],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1098,2754],0,0,1160)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1098,2754],0,0,-1)
    {
    Name = "E6_NM1"
    }
   -Wire-([1098,2754],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1116,2214],0,98339504,1490)
    {
    Name = "E2_NM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1026,2142],0,0,-1)
    {
    Name = "E2_NM"
    }
   -Wire-([1026,2142],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1044,2214],0,0,1050)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1044,2214],0,0,-1)
    {
    Name = "E2_NM1"
    }
   -Wire-([1044,2214],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1116,2502],0,98337872,1460)
    {
    Name = "E4_NM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1026,2430],0,0,-1)
    {
    Name = "E4_NM"
    }
   -Wire-([1026,2430],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1044,2502],0,0,1090)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1044,2502],0,0,-1)
    {
    Name = "E4_NM1"
    }
   -Wire-([1044,2502],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1296,1944],0,98343176,1550)
    {
    Name = "E1_ZM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1206,1872],0,0,-1)
    {
    Name = "E1_ZM"
    }
   -Wire-([1206,1872],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1224,1944],0,0,1010)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1224,1944],0,0,-1)
    {
    Name = "E1_ZM1"
    }
   -Wire-([1224,1944],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1350,2754],0,98339912,1390)
    {
    Name = "E6_ZM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1260,2682],0,0,-1)
    {
    Name = "E6_ZM"
    }
   -Wire-([1260,2682],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1278,2754],0,0,1170)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1278,2754],0,0,-1)
    {
    Name = "E6_ZM1"
    }
   -Wire-([1278,2754],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1296,2502],0,98348888,1450)
    {
    Name = "E4_ZM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1206,2430],0,0,-1)
    {
    Name = "E4_ZM"
    }
   -Wire-([1206,2430],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1224,2502],0,0,1100)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1224,2502],0,0,-1)
    {
    Name = "E4_ZM1"
    }
   -Wire-([1224,2502],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1872,1944],0,98346440,1510)
    {
    Name = "i1_ZM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1782,1872],0,0,-1)
    {
    Name = "i1_ZM"
    }
   -Wire-([1782,1872],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1800,1944],0,0,1330)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1800,1944],0,0,-1)
    {
    Name = "i1_ZM1"
    }
   -Wire-([1800,1944],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1854,2502],0,98341952,1420)
    {
    Name = "i4_ZM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1764,2430],0,0,-1)
    {
    Name = "i4_ZM"
    }
   -Wire-([1764,2430],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1782,2502],0,0,1130)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1782,2502],0,0,-1)
    {
    Name = "i4_ZM1"
    }
   -Wire-([1782,2502],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1368,3042],0,98362760,1370)
    {
    Name = "i7_ZM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1278,2970],0,0,-1)
    {
    Name = "i7_ZM"
    }
   -Wire-([1278,2970],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1296,3042],0,0,1210)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1296,3042],0,0,-1)
    {
    Name = "i7_ZM1"
    }
   -Wire-([1296,3042],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.fft([342,2484],0,0,1070)
    {
    Type = "3"
    Size = "0"
    F = "50.0 [Hz]"
    AMod = "0"
    PMod = "0"
    PModCS = "0"
    Filt = "1"
    Track = "0"
    Enab = "1"
    Fout = ""
    }
   0.datalabel([234,2448],0,0,-1)
    {
    Name = "E4_a"
    }
   0.datalabel([234,2484],0,0,-1)
    {
    Name = "E4_b"
    }
   0.datalabel([234,2520],0,0,-1)
    {
    Name = "E4_c"
    }
   -Wire-([234,2448],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([234,2484],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([234,2520],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.datalabel([450,2448],0,0,-1)
    {
    Name = "E4_PP"
    }
   0.datalabel([450,2484],0,0,-1)
    {
    Name = "E4_NP"
    }
   0.datalabel([450,2520],0,0,-1)
    {
    Name = "E4_ZP"
    }
   0.datalabel([306,2358],0,0,-1)
    {
    Name = "E4_PM"
    }
   0.datalabel([342,2358],0,0,-1)
    {
    Name = "E4_NM"
    }
   0.datalabel([378,2358],0,0,-1)
    {
    Name = "E4_ZM"
    }
   -Wire-([306,2358],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([342,2358],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([378,2358],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([414,2448],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([414,2484],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([414,2520],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.fft([342,2214],0,0,1030)
    {
    Type = "3"
    Size = "0"
    F = "50.0 [Hz]"
    AMod = "0"
    PMod = "0"
    PModCS = "0"
    Filt = "1"
    Track = "0"
    Enab = "1"
    Fout = ""
    }
   0.datalabel([234,2178],0,0,-1)
    {
    Name = "E2_a"
    }
   0.datalabel([234,2214],0,0,-1)
    {
    Name = "E2_b"
    }
   0.datalabel([234,2250],0,0,-1)
    {
    Name = "E2_c"
    }
   -Wire-([234,2178],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([234,2214],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([234,2250],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.datalabel([450,2178],0,0,-1)
    {
    Name = "E2_PP"
    }
   0.datalabel([450,2214],0,0,-1)
    {
    Name = "E2_NP"
    }
   0.datalabel([450,2250],0,0,-1)
    {
    Name = "E2_ZP"
    }
   0.datalabel([306,2088],0,0,-1)
    {
    Name = "E2_PM"
    }
   0.datalabel([342,2088],0,0,-1)
    {
    Name = "E2_NM"
    }
   0.datalabel([378,2088],0,0,-1)
    {
    Name = "E2_ZM"
    }
   -Wire-([306,2088],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([342,2088],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([378,2088],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([414,2178],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([414,2214],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([414,2250],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.pgb([666,2394],0,98358272,710)
    {
    Name = "E4_a"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([576,2322],0,0,-1)
    {
    Name = "E4"
    }
   -Wire-([576,2322],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([594,2394],0,0,700)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,2394],0,0,-1)
    {
    Name = "E4_a"
    }
   -Wire-([594,2394],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.datatap([594,2448],0,0,720)
    {
    Index = "2"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,2448],0,0,-1)
    {
    Name = "E4_b"
    }
   0.datatap([594,2520],0,0,740)
    {
    Index = "3"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([594,2520],0,0,-1)
    {
    Name = "E4_c"
    }
   -Wire-([576,2430],0,0,-1)
    {
    Vertex="0,0;0,-54"
    }
   -Wire-([576,2502],0,0,-1)
    {
    Vertex="0,0;0,-72"
    }
   0.pgb([666,2448],0,98301968,730)
    {
    Name = "E4_b"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.pgb([666,2520],0,98301152,750)
    {
    Name = "E4_c"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([594,2448],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   -Wire-([594,2520],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([648,2160],0,98310128,650)
    {
    Name = "E2_a"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([558,2088],0,0,-1)
    {
    Name = "E2"
    }
   -Wire-([558,2088],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([576,2160],0,0,640)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([576,2160],0,0,-1)
    {
    Name = "E2_a"
    }
   -Wire-([576,2160],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.datatap([576,2214],0,0,660)
    {
    Index = "2"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([576,2214],0,0,-1)
    {
    Name = "E2_b"
    }
   0.datatap([576,2286],0,0,680)
    {
    Index = "3"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([576,2286],0,0,-1)
    {
    Name = "E2_c"
    }
   -Wire-([558,2196],0,0,-1)
    {
    Vertex="0,0;0,-54"
    }
   -Wire-([558,2268],0,0,-1)
    {
    Vertex="0,0;0,-72"
    }
   0.pgb([648,2214],0,98307272,670)
    {
    Name = "E2_b"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.pgb([648,2286],0,98304416,690)
    {
    Name = "E2_c"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([576,2214],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   -Wire-([576,2286],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.pgb([1368,2214],0,98303192,1480)
    {
    Name = "E2_ZM1"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "kV"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([1278,2142],0,0,-1)
    {
    Name = "E2_ZM"
    }
   -Wire-([1278,2142],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   0.datatap([1296,2214],0,0,1060)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datalabel([1296,2214],0,0,-1)
    {
    Name = "E2_ZM1"
    }
   -Wire-([1296,2214],0,0,-1)
    {
    Vertex="0,0;72,0"
    }
   0.datalabel([1962,2394],2,0,-1)
    {
    Name = "i4"
    }
   0.datatap([1980,2448],7,0,760)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   -Wire-([1962,2502],0,0,-1)
    {
    Vertex="0,0;0,-108"
    }
   0.datatap([1980,2484],7,0,780)
    {
    Index = "2"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datatap([1980,2520],7,0,800)
    {
    Index = "3"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   -Wire-([1980,2484],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   -Wire-([1980,2520],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.datalabel([1998,2448],0,0,-1)
    {
    Name = "i4_a"
    }
   0.datalabel([1998,2484],0,0,-1)
    {
    Name = "i4_b"
    }
   0.datalabel([1998,2520],0,0,-1)
    {
    Name = "i4_c"
    }
   -Wire-([1980,2448],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.pgb([2016,2448],0,98308904,770)
    {
    Name = "i4a"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([1998,2448],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.pgb([2016,2484],0,98298704,790)
    {
    Name = "i4b"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([1998,2484],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.pgb([2016,2520],0,98299112,810)
    {
    Name = "i4c"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([1998,2520],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.datalabel([1980,1836],2,0,-1)
    {
    Name = "i1"
    }
   0.datatap([1998,1890],7,0,560)
    {
    Index = "1"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   -Wire-([1980,1944],0,0,-1)
    {
    Vertex="0,0;0,-108"
    }
   0.datatap([1998,1926],7,0,600)
    {
    Index = "2"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   0.datatap([1998,1962],7,0,620)
    {
    Index = "3"
    Dim = "1"
    Type = "2"
    Style = "0"
    Disp = "1"
    }
   -Wire-([1998,1926],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   -Wire-([1998,1962],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.datalabel([2016,1890],0,0,-1)
    {
    Name = "i1_a"
    }
   0.datalabel([2016,1926],0,0,-1)
    {
    Name = "i1_b"
    }
   0.datalabel([2016,1962],0,0,-1)
    {
    Name = "i1_c"
    }
   -Wire-([1998,1890],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.pgb([2034,1890],0,98495248,580)
    {
    Name = "i1a"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([2016,1890],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.pgb([2034,1926],0,98493208,610)
    {
    Name = "i1b"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([2016,1926],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.pgb([2034,1962],0,98499736,630)
    {
    Name = "i1c"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = "kA"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([2016,1962],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.fft([2268,2502],0,0,820)
    {
    Type = "3"
    Size = "0"
    F = "50.0 [Hz]"
    AMod = "0"
    PMod = "0"
    PModCS = "0"
    Filt = "1"
    Track = "0"
    Enab = "1"
    Fout = ""
    }
   0.datalabel([2160,2466],0,0,-1)
    {
    Name = "i4_a"
    }
   0.datalabel([2160,2502],0,0,-1)
    {
    Name = "i4_b"
    }
   0.datalabel([2160,2538],0,0,-1)
    {
    Name = "i4_c"
    }
   -Wire-([2160,2466],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([2160,2502],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([2160,2538],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.datalabel([2376,2466],0,0,-1)
    {
    Name = "i4_PP"
    }
   0.datalabel([2376,2502],0,0,-1)
    {
    Name = "i4_NP"
    }
   0.datalabel([2376,2538],0,0,-1)
    {
    Name = "i4_ZP"
    }
   0.datalabel([2232,2376],0,0,-1)
    {
    Name = "i4_PM"
    }
   0.datalabel([2268,2376],0,0,-1)
    {
    Name = "i4_NM"
    }
   0.datalabel([2304,2376],0,0,-1)
    {
    Name = "i4_ZM"
    }
   -Wire-([2232,2376],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([2268,2376],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([2304,2376],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([2340,2466],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([2340,2502],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([2340,2538],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.fft([2268,1926],0,0,1020)
    {
    Type = "3"
    Size = "0"
    F = "50.0 [Hz]"
    AMod = "0"
    PMod = "0"
    PModCS = "0"
    Filt = "1"
    Track = "0"
    Enab = "1"
    Fout = ""
    }
   0.datalabel([2160,1890],0,0,-1)
    {
    Name = "i1_a"
    }
   0.datalabel([2160,1926],0,0,-1)
    {
    Name = "i1_b"
    }
   0.datalabel([2160,1962],0,0,-1)
    {
    Name = "i1_c"
    }
   -Wire-([2160,1890],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([2160,1926],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([2160,1962],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.datalabel([2376,1890],0,0,-1)
    {
    Name = "i1_PP"
    }
   0.datalabel([2376,1926],0,0,-1)
    {
    Name = "i1_NP"
    }
   0.datalabel([2376,1962],0,0,-1)
    {
    Name = "i1_ZP"
    }
   0.datalabel([2232,1800],0,0,-1)
    {
    Name = "i1_PM"
    }
   0.datalabel([2268,1800],0,0,-1)
    {
    Name = "i1_NM"
    }
   0.datalabel([2304,1800],0,0,-1)
    {
    Name = "i1_ZM"
    }
   -Wire-([2232,1800],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([2268,1800],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([2304,1800],0,0,-1)
    {
    Vertex="0,0;0,54"
    }
   -Wire-([2340,1890],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([2340,1926],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([2340,1962],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   0.multimeter([990,1044],0,0,200)
    {
    MeasI = "0"
    MeasV = "0"
    MeasP = "1"
    MeasQ = "1"
    RMS = "0"
    MeasPh = "0"
    S = "1.0 [MVA]"
    BaseV = "1.0 [kV]"
    TS = "0.02 [s]"
    Freq = "60.0 [Hz]"
    Dis = "1"
    CurI = ""
    VolI = ""
    P = "P1"
    Q = "Q1"
    Vrms = ""
    Ph = ""
    hide1 = "1"
    hide2 = "1"
    Pd = "0,01277"
    Qd = "0,002742"
    Vd = ""
    }
   0.fixed_load([1080,1008],4,0,-1)
    {
    PO = "0.05[MW]"
    QO = "0.01[MVAR]"
    VBO = "11 [kV]"
    NP = "2"
    NQ = "2"
    KPF = "0"
    KQF = "0"
    FR = "50 [Hz]"
    Dtls = "1"
    R1 = ""
    L1 = ""
    C1 = ""
    }
   0.voltmetergnd([1188,990],0,0,160)
    {
    Name = "E3"
    }
   0.multimeter([1206,990],0,0,180)
    {
    MeasI = "0"
    MeasV = "0"
    MeasP = "1"
    MeasQ = "1"
    RMS = "0"
    MeasPh = "0"
    S = "1.0 [MVA]"
    BaseV = "1.0 [kV]"
    TS = "0.02 [s]"
    Freq = "60.0 [Hz]"
    Dis = "1"
    CurI = ""
    VolI = ""
    P = "P2"
    Q = "Q2"
    Vrms = ""
    Ph = ""
    hide1 = "1"
    hide2 = "1"
    Pd = "0,02557"
    Qd = "0,002767"
    Vd = ""
    }
   0.fixed_load([1350,972],4,0,-1)
    {
    PO = "0.10[MW]"
    QO = "0.01 [MVAR]"
    VBO = "11 [kV]"
    NP = "2"
    NQ = "2"
    KPF = "0"
    KQF = "0"
    FR = "50 [Hz]"
    Dtls = "1"
    R1 = ""
    L1 = ""
    C1 = ""
    }
   0.multimeter([684,1278],0,0,360)
    {
    MeasI = "0"
    MeasV = "0"
    MeasP = "1"
    MeasQ = "1"
    RMS = "0"
    MeasPh = "0"
    S = "1.0 [MVA]"
    BaseV = "1.0 [kV]"
    TS = "0.02 [s]"
    Freq = "60.0 [Hz]"
    Dis = "1"
    CurI = ""
    VolI = ""
    P = "P3"
    Q = "Q3"
    Vrms = ""
    Ph = ""
    hide1 = "1"
    hide2 = "1"
    Pd = "0,01275"
    Qd = "0,002729"
    Vd = ""
    }
   0.fixed_load([756,1296],4,0,-1)
    {
    PO = "0.05[MW]"
    QO = "0.01 [MVAR]"
    VBO = "11 [kV]"
    NP = "2"
    NQ = "2"
    KPF = "0"
    KQF = "0"
    FR = "50 [Hz]"
    Dtls = "1"
    R1 = ""
    L1 = ""
    C1 = ""
    }
   0.multimeter([990,1404],0,0,430)
    {
    MeasI = "0"
    MeasV = "0"
    MeasP = "1"
    MeasQ = "1"
    RMS = "0"
    MeasPh = "0"
    S = "1.0 [MVA]"
    BaseV = "1.0 [kV]"
    TS = "0.02 [s]"
    Freq = "60.0 [Hz]"
    Dis = "1"
    CurI = ""
    VolI = ""
    P = "P4"
    Q = "Q4"
    Vrms = ""
    Ph = ""
    hide1 = "1"
    hide2 = "1"
    Pd = "0,05096"
    Qd = "0,002737"
    Vd = ""
    }
   0.fixed_load([1008,1422],4,0,-1)
    {
    PO = "0.20[MW]"
    QO = "0.01 [MVAR]"
    VBO = "11 [kV]"
    NP = "2"
    NQ = "2"
    KPF = "0"
    KQF = "0"
    FR = "50 [Hz]"
    Dtls = "1"
    R1 = ""
    L1 = ""
    C1 = ""
    }
   0.multimeter([1206,1242],0,0,380)
    {
    MeasI = "0"
    MeasV = "0"
    MeasP = "1"
    MeasQ = "1"
    RMS = "0"
    MeasPh = "0"
    S = "1.0 [MVA]"
    BaseV = "1.0 [kV]"
    TS = "0.02 [s]"
    Freq = "60.0 [Hz]"
    Dis = "1"
    CurI = ""
    VolI = ""
    P = "P5"
    Q = "Q5"
    Vrms = ""
    Ph = ""
    hide1 = "1"
    hide2 = "1"
    Pd = "0,0127"
    Qd = "0,002735"
    Vd = ""
    }
   0.fixed_load([1278,1242],7,0,-1)
    {
    PO = "0.05[MW]"
    QO = "0.01[MVAR]"
    VBO = "11 [kV]"
    NP = "2"
    NQ = "2"
    KPF = "0"
    KQF = "0"
    FR = "50 [Hz]"
    Dtls = "1"
    R1 = ""
    L1 = ""
    C1 = ""
    }
   0.multimeter([1476,1116],0,0,270)
    {
    MeasI = "0"
    MeasV = "0"
    MeasP = "1"
    MeasQ = "1"
    RMS = "0"
    MeasPh = "0"
    S = "1.0 [MVA]"
    BaseV = "1.0 [kV]"
    TS = "0.02 [s]"
    Freq = "60.0 [Hz]"
    Dis = "1"
    CurI = ""
    VolI = ""
    P = "P6"
    Q = "Q6"
    Vrms = ""
    Ph = ""
    hide1 = "1"
    hide2 = "1"
    Pd = "0,01278"
    Qd = "0,00281"
    Vd = ""
    }
   0.fixed_load([1512,1152],4,0,-1)
    {
    PO = "0.05[MW]"
    QO = "0.01 [MVAR]"
    VBO = "11 [kV]"
    NP = "2"
    NQ = "2"
    KPF = "0"
    KQF = "0"
    FR = "50 [Hz]"
    Dtls = "1"
    R1 = ""
    L1 = ""
    C1 = ""
    }
   -Wire-([702,1278],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   -Wire-([1224,990],0,0,-1)
    {
    Vertex="0,0;54,0;54,-36;126,-36"
    }
   -Wire-([1494,1116],0,0,-1)
    {
    Vertex="0,0;18,0;18,36"
    }
   0.tbreakn([1638,810],0,0,110)
    {
    NUMS = "1"
    INIT = "0"
    TO1 = "21.0 [s]"
    TO2 = "1.05 [s]"
    }
   0.datalabel([1602,810],0,0,-1)
    {
    Name = "BG"
    }
   -Wire-([1692,1116],0,0,-1)
    {
    Vertex="0,0;18,0"
    }
   0.datalabel([1782,1296],7,0,-1)
    {
    Name = "W3"
    }
   0.datalabel([1746,1296],4,0,-1)
    {
    Name = "Tm3"
    }
   -Wire-([1746,1152],0,0,-1)
    {
    Vertex="0,0;-36,0"
    }
   0.datalabel([1710,1116],6,0,-1)
    {
    Name = "If3"
    }
   -Wire-([1818,1152],0,0,-1)
    {
    Vertex="0,0;-36,0"
    }
   0.datalabel([1818,1152],6,0,-1)
    {
    Name = "Ef3"
    }
   0.exc_scrx([1746,1116],4,0,1320)
    {
    T1 = "0.02 [s]"
    Ta = "1.5 [s]"
    Tb = "1.0 [s]"
    Te = "0.02 [s]"
    K = "100 [pu]"
    Emax = "5 [pu]"
    Emin = "-5 [pu]"
    Vbase = "0.48 [kV]"
    Ibase = "13.12 [kA]"
    Rrev = "15000 [ohm]"
    IBSF = "1"
    IRef = "0"
    Enab = "1"
    IExst = "0"
    View = "1"
    }
   0.nodeloop([1692,1224],4,0,390)
    {
    View = "1"
    }
   0.sync_machine([1746,1224],4,0,1310)
    {
    Name = "HG3"
    Nqaxw = "1"
    Cnfg = "0"
    MM = "1"
    CfRa = "0"
    MSat = "0"
    icTyp = "1"
    Iscl = "1"
    View = "1"
    itrfa = "0"
    izro = "0"
    Icsp = "0"
    Icmp = "0"
    Immd = "0"
    Ifmlt = "0"
    Term = "0"
    Ts = "0.02 [s]"
    Iexc = "0"
    Igov = "1"
    Ospd = "0"
    machsw = "1"
    Enab = "1"
    npadjs = "0"
    pset = "0.0 [MW]"
    nftrsw = "0"
    hmult = "1.0"
    sdmftr = "1.0"
    sdmspd = "1.0"
    npadjm = "0"
    fldmlt = "1.0"
    nfldsw = "0"
    Vbase = "1.385 [kV]"
    Ibase = "0.175 [kA]"
    OMO = "314.2 [rad/s]"
    H = "24.0 [s]"
    D = "0.04 [pu]"
    RNeut = "1.0E5 [pu]"
    XNeut = "0 [pu]"
    Ri = "200.0 [pu]"
    NOM = "1.0"
    Rs1 = "0.0025 [pu]"
    XS1 = "0.14 [pu]"
    XMD0 = "1.66 [pu]"
    R2D = "0.00043 [pu]"
    X2D = "0.2004 [pu]"
    R3D = "0.0051 [pu]"
    X3D = "0.0437 [pu]"
    X230 = "0.0 [pu]"
    XMQ = "0.91 [pu]"
    R2Q = "0.00842 [pu]"
    X2Q = "0.106 [pu]"
    R3Q = "8.1942E-03 [pu]"
    X3Q = "9.4199E-02 [pu]"
    X231 = "0.0 [pu]"
    Ra = "0.0 [pu]"
    Ta = "0.278 [s]"
    Xp = "0.15 [pu]"
    Xd = "3.81 [pu]"
    Xd' = "0.3 [pu]"
    Tdo' = "4[s]"
    Xd'' = "0.230 [pu]"
    Tdo'' = "0.03 [s]"
    Gfld = "1.0E+2 [pu]"
    Xkf = "0.0 [pu]"
    Xq = "1.76 [pu]"
    Xq' = "0.228 [pu]"
    Tqo' = "0.85 [s]"
    Xq'' = "0.25 [pu]"
    Tqo'' = "0.03 [s]"
    AGFC = "1.0"
    X1 = "0.0"
    Y1 = "0.0 [pu]"
    X2 = "0.5"
    Y2 = "0.5 [pu]"
    X3 = "0.8"
    Y3 = "0.79 [pu]"
    X4 = "1.0"
    Y4 = "0.947 [pu]"
    X5 = "1.2"
    Y5 = "1.076 [pu]"
    X6 = "1.5"
    Y6 = "1.2 [pu]"
    X7 = "1.8"
    Y7 = "1.26 [pu]"
    X8 = "2.2"
    Y8 = "1.32 [pu]"
    X9 = "3.2"
    Y9 = "1.53 [pu]"
    X10 = "4.2"
    Y10 = "1.74 [pu]"
    VT = "1.0 [pu]"
    Pheta = "0.007 [rad]"
    Trmpv = "0.1 [s]"
    Sysfl = "100.0 [pu]"
    Ptcon = "0.2 [s]"
    P0 = "4 [MW]"
    Q0 = "0.0 [MVAR]"
    Theti = "3.141592 [rad]"
    Idi = "0.0 [pu]"
    Iqi = "0.0 [pu]"
    Ifi = "0.0 [pu]"
    Spdi = "1.0 [pu]"
    POut = ""
    QOut = ""
    Vneut = ""
    Cneut = ""
    Lang = ""
    Theta = ""
    Wang = ""
    Tesmt = ""
    PQscl = "0"
    InExc = "InitEx3"
    InGov = "InitGv3"
    Mon1 = "1"
    Chn1 = ""
    Mon2 = "1"
    Chn2 = ""
    Mon3 = "1"
    Chn3 = ""
    Mon4 = "1"
    Chn4 = ""
    Mon5 = "1"
    Chn5 = ""
    Mon6 = "1"
    Chn6 = ""
    }
   0.const([1854,1116],4,0,300)
    {
    Name = ""
    Value = "1"
    }
   0.pgb([1872,1224],1,98447512,1610)
    {
    Name = "Te3"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([1872,1224],0,0,-1)
    {
    Vertex="0,0;-54,0"
    }
   0.pgb([1854,1242],1,98442616,1600)
    {
    Name = "Tm"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([1854,1242],0,0,-1)
    {
    Vertex="0,0;-36,0;-36,18"
    }
   0.datalabel([1710,1296],4,0,-1)
    {
    Name = "Tm03"
    }
   0.wind_source([1998,1242],0,0,400)
    {
    EXT = "0"
    BWV = "8 [m/s]"
    Gust = "1"
    Ramp = "1"
    Noise = "1"
    Damp = "0"
    TC = "0.025 [s]"
    MAXG = "1 [m/s]"
    TG = "0.2 [s]"
    T1G = "0.5"
    NG = "0.7"
    MAXR = "1 [m/s]"
    TR = "1 [s]"
    T1R = "1"
    NR = "1"
    N = "50"
    DW = "1 [rad/s]"
    Kn = "0.0192"
    F = "600 [m]"
    ISEED = "8"
    TRM = "0.35 [s]"
    }
   0.wind_turbine([2394,1242],0,0,1300)
    {
    Gmva = "1.62 [MVA]"
    Wrat = "376.99 [rad/s]"
    Rad = "31.5 [m]"
    Area = "3177 [m*m]"
    Airden = "1.225 [kg/m^3]"
    Eff = "0.979 [pu]"
    Gratio = "90.5"
    Mod = "0"
    }
   0.wind_governor([2394,1494],0,0,1260)
    {
    Pcnt = "1"
    Gen = "1"
    Wrat = "376.99 [rad/s]"
    Tmva = "0.2 [MW]"
    Gmva = "0.25 [MVA]"
    Gov = "0"
    Gr = "90 [pu]"
    Pref = "1 [MW]"
    Wref = "376.99 [rad/s]"
    Kp = "6.2 [deg/pu]"
    Ki = "6.2 [deg/pu]"
    Piul = "90"
    Pill = "25.0"
    Ks = "46.9 [deg/pu]"
    Gmul = "30 [deg/pu]"
    Dwm = "0.008 [rad/s]"
    Bo = "10 [deg]"
    K4 = "0.1 [s]"
    Arl = "1"
    Rl = "10.0 [deg/s]"
    Pal = "1"
    Bll = "0 [deg]"
    Bul = "25 [deg]"
    Nf = "0"
    Type = "5"
    Wf = "10.0 [rad/s]"
    Df = "0.3"
    }
   -Wire-([2394,1314],0,0,-1)
    {
    Vertex="0,0;0,126"
    }
   -Wire-([2070,1242],0,0,-1)
    {
    Vertex="0,0;234,0"
    }
   -Wire-([2466,1224],0,0,-1)
    {
    Vertex="0,0;90,0"
    }
   0.pgb([2556,1224],0,98444248,1590)
    {
    Name = "Tm"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "pu"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([2466,1260],0,0,-1)
    {
    Vertex="0,0;90,0"
    }
   0.pgb([2556,1260],0,98446696,1580)
    {
    Name = "P"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "pu"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([2538,1260],0,0,-1)
    {
    Vertex="0,0;0,324"
    }
   -Wire-([2538,1584],0,0,-1)
    {
    Vertex="0,0;-270,0"
    }
   -Wire-([2268,1512],0,0,-1)
    {
    Vertex="0,0;0,72"
    }
   -Wire-([2268,1512],0,0,-1)
    {
    Vertex="0,0;54,0"
    }
   -Wire-([2322,1260],0,0,-1)
    {
    Vertex="0,0;-18,0;-18,216;0,216"
    }
   0.emtconst([1908,1440],0,0,460)
    {
    Name = ""
    Value = "1"
    }
   0.gain([1980,1440],0,0,470)
    {
    G = "60.0"
    COM = "Gain"
    Dim = "1"
    }
   0.mult([2052,1440],0,0,950)
    {
    }
   0.div([2124,1440],0,0,960)
    {
    }
   -Wire-([2304,1422],0,0,-1)
    {
    Vertex="0,0;-144,0;-144,18"
    }
   -Wire-([2124,1476],0,0,-1)
    {
    Vertex="0,0;0,36"
    }
   0.consti([2070,1530],0,0,500)
    {
    Name = "pole pair"
    Value = "100"
    }
   -Wire-([2106,1530],0,0,-1)
    {
    Vertex="0,0;18,0;18,-18"
    }
   0.consti([2016,1476],0,0,480)
    {
    Name = ""
    Value = "100"
    }
   -Wire-([2304,1242],0,0,-1)
    {
    Vertex="0,0;18,0;18,-18"
    }
   0.pgb([2196,1296],0,98439760,440)
    {
    Name = "Vw"
    Group = ""
    Display = "0"
    Scale = "1.0"
    Units = "m/s"
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Wire-([2178,1242],0,0,-1)
    {
    Vertex="0,0;0,54;18,54"
    }
   -Wire-([1746,1314],0,0,-1)
    {
    Vertex="0,0;162,0;162,-234;774,-234;774,-90"
    }
   -Wire-([1746,1296],0,0,-1)
    {
    Vertex="0,0;0,18"
    }
   -Wire-([1692,1116],0,0,-1)
    {
    Vertex="0,0;0,72"
    }
   -Wire-([1710,1224],0,0,-1)
    {
    Vertex="0,0;-18,0"
    }
   -Wire-([1224,1242],0,0,-1)
    {
    Vertex="0,0;36,0"
    }
   -Wire-([1080,990],0,0,-1)
    {
    Vertex="0,0;-54,0;-54,54;-72,54"
    }
   0.datalabel([108,1242],0,0,-1)
    {
    Name = "P5"
    }
   0.datalabel([108,1116],0,0,-1)
    {
    Name = "P3"
    }
   0.pgb([108,1242],0,98462608,1640)
    {
    Name = "P5"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.pgb([108,1116],0,98456896,1680)
    {
    Name = "P3"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([180,1242],0,0,-1)
    {
    Name = "Q5"
    }
   0.datalabel([180,1116],0,0,-1)
    {
    Name = "Q3"
    }
   0.pgb([180,1242],0,98458936,1630)
    {
    Name = "Q5"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.pgb([180,1116],0,98455672,1670)
    {
    Name = "Q3"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([108,990],0,0,-1)
    {
    Name = "P1"
    }
   0.pgb([108,990],0,98454856,1720)
    {
    Name = "P1"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([180,990],0,0,-1)
    {
    Name = "Q1"
    }
   0.pgb([180,990],0,98450368,1710)
    {
    Name = "Q1"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([108,1044],0,0,-1)
    {
    Name = "P2"
    }
   0.pgb([108,1044],0,98451184,1700)
    {
    Name = "P2"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([180,1044],0,0,-1)
    {
    Name = "Q2"
    }
   0.pgb([180,1044],0,98456488,1690)
    {
    Name = "Q2"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([108,1188],0,0,-1)
    {
    Name = "P4"
    }
   0.pgb([108,1188],0,98450776,1660)
    {
    Name = "P4"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([180,1188],0,0,-1)
    {
    Name = "Q4"
    }
   0.pgb([180,1188],0,98451592,1650)
    {
    Name = "Q4"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([108,1314],0,0,-1)
    {
    Name = "P6"
    }
   0.pgb([108,1314],0,98452408,320)
    {
    Name = "P6"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   0.datalabel([180,1314],0,0,-1)
    {
    Name = "Q6"
    }
   0.pgb([180,1314],0,98458120,340)
    {
    Name = "Q6"
    Group = ""
    Display = "1"
    Scale = "1.0"
    Units = ""
    mrun = "0"
    Pol = "0"
    Min = "-2.0"
    Max = "2.0"
    }
   -Plot-([306,3546],0)
    {
    Title = "$(GROUP) : Graphs"
    Draw = 1
    Area = [0,0,0,0]
    Posn = [306,3546]
    Icon = [-1,-1]
    Extents = 0,0,576,288
    XLabel = " "
    AutoPan = "false,75"
    Graph([0,0],[0,0,576,225],"Voltage")
     {
     Options = 0
     Units = ""
     Curve(0,"E1_a",0,,,)
     Curve(0,"E1_b",0,,,)
     Curve(0,"E1_c",0,,,)
     }
    }
   -Plot-([936,3546],0)
    {
    Title = "$(GROUP) : Graphs"
    Draw = 1
    Area = [0,0,0,0]
    Posn = [936,3546]
    Icon = [-1,-1]
    Extents = 0,0,576,288
    XLabel = " "
    AutoPan = "false,75"
    Graph([0,0],[0,0,576,225],"Voltage")
     {
     Options = 0
     Units = ""
     Curve(0,"E2_a",0,,,)
     Curve(0,"E2_b",0,,,)
     Curve(0,"E2_c",0,,,)
     }
    }
   -Plot-([2340,3546],0)
    {
    Title = "$(GROUP) : Graphs"
    Draw = 1
    Area = [0,0,0,0]
    Posn = [2340,3546]
    Icon = [-1,-1]
    Extents = 0,0,576,288
    XLabel = " "
    AutoPan = "false,75"
    Graph([0,0],[0,0,576,225],"y")
     {
     Options = 128
     Units = ""
     Curve(98328080,"i7_PM1",0,,,)
     Curve(98326040,"i7_NM1",0,,,)
     Curve(98362760,"i7_ZM1",0,,,)
     }
    }
   -Plot-([1638,3546],0)
    {
    Title = "$(GROUP) : Graphs"
    Draw = 1
    Area = [0,0,0,0]
    Posn = [1638,3546]
    Icon = [-1,-1]
    Extents = 0,0,576,288
    XLabel = " "
    AutoPan = "false,75"
    Graph([0,0],[0,0,576,225],"y")
     {
     Options = 128
     Units = ""
     Curve(98327264,"E4_PM1",0,,,)
     Curve(98337872,"E4_NM1",0,,,)
     Curve(98348888,"E4_ZM1",0,,,)
     }
    }
   -Plot-([954,3978],0)
    {
    Title = "Different Bus Voltage"
    Draw = 1
    Area = [0,0,666,324]
    Posn = [954,3978]
    Icon = [-1,-1]
    Extents = 0,0,666,324
    XLabel = " "
    AutoPan = "false,75"
    Graph([0,0],[0,0,666,261],"Voltage")
     {
     Options = 1
     Units = ""
     Curve(0,"E1_PM1",0,,,)
     Curve(0,"E2_PM1",0,,,)
     Curve(0,"E4_PM1",0,,0,)
     Curve(0,"E6_PM1",0,,0,)
     }
    }
   -Plot-([306,3978],0)
    {
    Title = "Current"
    Draw = 1
    Area = [0,0,0,0]
    Posn = [306,3978]
    Icon = [-1,-1]
    Extents = 0,0,576,288
    XLabel = " "
    AutoPan = "false,75"
    Graph([0,0],[0,0,576,225],"y")
     {
     Options = 1
     Units = ""
     Curve(0,"i1_PM1",0,,,)
     Curve(0,"i7_PM1",0,,0,)
     }
    }
   }
  }
 }

