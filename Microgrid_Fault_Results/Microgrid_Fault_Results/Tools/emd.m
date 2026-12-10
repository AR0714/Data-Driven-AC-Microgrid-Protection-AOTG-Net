function [modes, ort, nbsym] = emd(x, varargin)
x = x(:)'; N = length(x);
MAXMODES = 10; MAXITER = 200; SD_THR = 0.2;
k = 1;
while k <= length(varargin)
    if ischar(varargin{k})
        switch upper(varargin{k})
            case 'MAXMODES', MAXMODES = varargin{k+1}; k = k+2;
            case 'MAXITERATIONS', MAXITER = varargin{k+1}; k = k+2;
            otherwise, k = k+1;
        end
    else
        k = k+1;
    end
end
modes = zeros(MAXMODES+1, N); nModes = 0; r = x;
while nModes < MAXMODES
    [nMax, nMin] = countExtrema(r);
    if (nMax + nMin) < 2; break; end
    h = r;
    for iter = 1:MAXITER
        [nMx, nMn] = countExtrema(h);
        if nMx < 2 || nMn < 2; break; end
        [maxEnv, minEnv] = buildEnvelopes(h, N);
        meanEnv = (maxEnv + minEnv) / 2;
        h_prev = h; h = h - meanEnv;
        sd = sum((h_prev - h).^2) / (sum(h_prev.^2) + eps);
        if sd < SD_THR; break; end
    end
    nModes = nModes + 1; modes(nModes,:) = h; r = r - h;
end
nModes = nModes + 1; modes(nModes,:) = r;
modes = modes(1:nModes,:); ort = 0; nbsym = nModes;
end

function [nMax, nMin] = countExtrema(x)
d = diff(x);
nMax = sum(d(1:end-1) > 0 & d(2:end) < 0);
nMin = sum(d(1:end-1) < 0 & d(2:end) > 0);
end

function [maxEnv, minEnv] = buildEnvelopes(x, N)
t = 1:N;
d = diff(x);
maxIdx = find(d(1:end-1) > 0 & d(2:end) < 0) + 1;
minIdx = find(d(1:end-1) < 0 & d(2:end) > 0) + 1;
if length(maxIdx) < 2, maxEnv = zeros(1,N); else
    maxEnv = interp1([1 maxIdx N],[x(1) x(maxIdx) x(N)],t,'spline'); end
if length(minIdx) < 2, minEnv = zeros(1,N); else
    minEnv = interp1([1 minIdx N],[x(1) x(minIdx) x(N)],t,'spline'); end
end